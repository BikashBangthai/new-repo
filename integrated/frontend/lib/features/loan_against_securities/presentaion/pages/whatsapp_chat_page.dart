// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:loan_against_security/core/services/auth_api_service.dart';

/// WhatsApp chat page — opened in a NEW browser tab.
/// sessionToken is passed via URL param (waToken).
/// This page does NOT call whatsappInit — session was already created
/// by the original tab before opening this tab.
class WhatsappChatPage extends StatefulWidget {
  final String sessionToken;  // the resolved session token
  final String journeyId;
  final String userName;
  final String customerId;
  final String phone;
  final String identifyToken; // carries the session token when opened from URL

  const WhatsappChatPage({
    super.key,
    required this.sessionToken,
    required this.journeyId,
    required this.userName,
    required this.customerId,
    required this.phone,
    required this.identifyToken,
  });

  @override
  State<WhatsappChatPage> createState() => _WhatsappChatPageState();
}

class _WhatsappChatPageState extends State<WhatsappChatPage> {
  bool _isApproving = false;
  bool _isDenying = false;
  bool _isDone = false;
  bool _isApproved = false;

  // The actual session token to use for API calls
  late String _token;

  final List<_ChatMessage> _messages = [];

  @override
  void initState() {
    super.initState();
    // Use identifyToken as session token (it contains the waToken from URL)
    _token = widget.identifyToken.isNotEmpty
        ? widget.identifyToken
        : widget.sessionToken;

    // Show the login request message
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) {
        setState(() {
          _messages.add(_ChatMessage(
            text: '🔐 *Login Request*\n\nHello *${widget.userName}*,\n\n'
                'A login attempt was made on your *HDFC Bank Loan Against Securities* account.\n\n'
                '📱 *Service:* Loan Against Securities\n'
                '🕐 *Time:* ${_currentTime()}\n'
                '🌐 *Channel:* Web Browser\n\n'
                'Please approve or deny this request using the buttons below.',
            isBank: true,
            time: _currentTime(),
          ));
        });
      }
    });
  }

  // ── Approve ───────────────────────────────────────────────────────────────
  Future<void> _approve() async {
    setState(() {
      _isApproving = true;
      _messages.add(_ChatMessage(text: '✅ Approve', isBank: false, time: _currentTime()));
    });

    try {
      // Step 1: validate (INITIATED → VALIDATED)
      final validateRes = await AuthApiService.whatsappValidate(
        sessionToken: _token,
        journeyId: widget.journeyId,
      );
      final vStatus = validateRes['status'] as String?;

      if (vStatus == 'VALIDATED' || vStatus == 'INVALID_STATE') {
        // Step 2: approve (VALIDATED → APPROVED)
        final approveRes = await AuthApiService.whatsappApprove(
          sessionToken: _token,
          journeyId: widget.journeyId,
        );
        final aStatus = approveRes['status'] as String?;

        if (aStatus == 'APPROVED') {
          if (mounted) {
            setState(() {
              _messages.add(_ChatMessage(
                text: '✅ *Login Approved!*\n\nYou have successfully approved the login request.\n\nThis tab will close. The main tab will redirect to your dashboard.',
                isBank: true,
                time: _currentTime(),
              ));
              _isDone = true;
              _isApproved = true;
            });
            await Future.delayed(const Duration(milliseconds: 1500));
            html.window.close(); // close this tab
          }
        } else {
          _addError('Approval failed ($aStatus). Please try again.');
        }
      } else if (vStatus == 'EXPIRED' || vStatus == 'JOURNEY_EXPIRED') {
        _addError('Session expired. Please go back and try again.');
      } else {
        _addError('Could not process ($vStatus). Please try again.');
      }
    } catch (e) {
      _addError('Network error. Please check your connection.');
    }

    if (mounted) setState(() => _isApproving = false);
  }

  // ── Deny ──────────────────────────────────────────────────────────────────
  Future<void> _deny() async {
    setState(() {
      _isDenying = true;
      _messages.add(_ChatMessage(text: '❌ Deny', isBank: false, time: _currentTime()));
    });

    try {
      final validateRes = await AuthApiService.whatsappValidate(
        sessionToken: _token,
        journeyId: widget.journeyId,
      );
      final vStatus = validateRes['status'] as String?;

      if (vStatus == 'VALIDATED' || vStatus == 'INVALID_STATE') {
        final denyRes = await AuthApiService.whatsappDeny(
          sessionToken: _token,
          journeyId: widget.journeyId,
        );
        final dStatus = denyRes['status'] as String?;

        if (dStatus == 'REJECTED') {
          if (mounted) {
            setState(() {
              _messages.add(_ChatMessage(
                text: '❌ *Login Denied.*\n\nYou have denied the login request. The login attempt has been blocked.',
                isBank: true,
                time: _currentTime(),
              ));
              _isDone = true;
              _isApproved = false;
            });
            await Future.delayed(const Duration(milliseconds: 1500));
            html.window.close(); // close this tab
          }
        } else {
          _addError('Deny failed ($dStatus).');
        }
      } else {
        _addError('Session invalid ($vStatus).');
      }
    } catch (e) {
      _addError('Network error. Please check your connection.');
    }

    if (mounted) setState(() => _isDenying = false);
  }

  void _addError(String msg) {
    if (!mounted) return;
    setState(() {
      _messages.add(_ChatMessage(text: '⚠️ $msg', isBank: true, time: _currentTime()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFECE5DD),
      body: Column(
        children: [
          _buildTopBar(),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: _messages.length,
              itemBuilder: (context, i) => _buildMessage(_messages[i]),
            ),
          ),
          if (!_isDone) _buildActionBar(),
          if (_isDone) _buildResultBar(),
        ],
      ),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: EdgeInsets.fromLTRB(8, MediaQuery.of(context).padding.top + 8, 16, 10),
      color: const Color(0xFF075E54),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 22,
            backgroundColor: Color(0xFF25D366),
            child: Icon(Icons.account_balance, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('HDFC Bank Ltd',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)),
                Text('Business Account ✓',
                    style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: const Color(0xFF25D366), borderRadius: BorderRadius.circular(10)),
            child: const Text('DEMO', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildMessage(_ChatMessage msg) {
    return Align(
      alignment: msg.isBank ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
        decoration: BoxDecoration(
          color: msg.isBank ? Colors.white : const Color(0xFFDCF8C6),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12),
            topRight: const Radius.circular(12),
            bottomLeft: Radius.circular(msg.isBank ? 0 : 12),
            bottomRight: Radius.circular(msg.isBank ? 12 : 0),
          ),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 3, offset: const Offset(0, 1))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (msg.isBank)
              const Padding(
                padding: EdgeInsets.only(bottom: 4),
                child: Text('HDFC Bank Ltd',
                    style: TextStyle(color: Color(0xFF075E54), fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            _parseText(msg.text),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(msg.time, style: const TextStyle(fontSize: 10, color: Colors.black38)),
                if (!msg.isBank) ...[
                  const SizedBox(width: 4),
                  const Icon(Icons.done_all, size: 14, color: Color(0xFF34B7F1)),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _parseText(String text) {
    final spans = <TextSpan>[];
    final regex = RegExp(r'\*(.*?)\*');
    int last = 0;
    for (final m in regex.allMatches(text)) {
      if (m.start > last) {
        spans.add(TextSpan(text: text.substring(last, m.start),
            style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.5)));
      }
      spans.add(TextSpan(text: m.group(1),
          style: const TextStyle(fontSize: 13, color: Colors.black87, fontWeight: FontWeight.bold, height: 1.5)));
      last = m.end;
    }
    if (last < text.length) {
      spans.add(TextSpan(text: text.substring(last),
          style: const TextStyle(fontSize: 13, color: Colors.black87, height: 1.5)));
    }
    return RichText(text: TextSpan(children: spans));
  }

  Widget _buildActionBar() {
    return Container(
      padding: const EdgeInsets.all(12),
      color: const Color(0xFFF0F0F0),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton.icon(
              onPressed: _isApproving || _isDenying ? null : _approve,
              icon: _isApproving
                  ? const SizedBox(width: 18, height: 18,
                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : const Icon(Icons.check_circle, color: Colors.white, size: 20),
              label: Text(_isApproving ? 'Approving...' : 'Approve',
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF25D366),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _isApproving || _isDenying ? null : _deny,
              icon: _isDenying
                  ? const SizedBox(width: 18, height: 18,
                      child: CircularProgressIndicator(color: Colors.red, strokeWidth: 2))
                  : const Icon(Icons.cancel_outlined, color: Colors.red, size: 20),
              label: Text(_isDenying ? 'Denying...' : 'Deny',
                  style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 15)),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: const BorderSide(color: Colors.red, width: 1.5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: _isApproved ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE),
      child: Row(
        children: [
          Icon(_isApproved ? Icons.check_circle : Icons.cancel,
              color: _isApproved ? const Color(0xFF25D366) : Colors.red, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _isApproved
                  ? 'Login approved! This tab is closing…'
                  : 'Login denied. This tab is closing…',
              style: TextStyle(
                  fontSize: 13, fontWeight: FontWeight.w500,
                  color: _isApproved ? const Color(0xFF1B5E20) : Colors.red.shade800),
            ),
          ),
        ],
      ),
    );
  }

  String _currentTime() {
    final now = DateTime.now();
    final h = now.hour % 12 == 0 ? 12 : now.hour % 12;
    final m = now.minute.toString().padLeft(2, '0');
    final ampm = now.hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $ampm';
  }
}

class _ChatMessage {
  final String text;
  final bool isBank;
  final String time;
  _ChatMessage({required this.text, required this.isBank, required this.time});
}
