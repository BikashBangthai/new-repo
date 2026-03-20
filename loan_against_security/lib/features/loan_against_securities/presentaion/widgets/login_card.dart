import 'package:flutter/material.dart';
import 'package:design_kit/design_kit.dart';
import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/constants/app_strings.dart';
import '../providers/login_provider.dart';
import 'qr_login_card.dart';
import 'mobile_input_field.dart';
import 'dob_input_field.dart';
import 'consent_checkbox.dart';
import 'otp_button.dart';
import '../state/login_state.dart';
import 'popups/whatsapp_approval_dialog.dart';

class LoginCard extends StatefulWidget {
  const LoginCard({super.key});

  @override
  State<LoginCard> createState() => _LoginCardState();
}

class _LoginCardState extends State<LoginCard> {
  final _phoneController = TextEditingController();
  final _phoneFocusNode = FocusNode();
  final _identityController = TextEditingController();
  final _provider = LoginProvider();

  @override
  void initState() {
    super.initState();
    _identityController.addListener(() {
      _provider.setIdentity(_identityController.text);
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _phoneFocusNode.dispose();
    _identityController.dispose();
    _provider.dispose();
    super.dispose();
  }

  // ── Login handler extracted outside builder ─────────────
  Future<void> _handleLogin(String phone) async {
    await _provider.login();
    if (!mounted) return; // ← safe here inside State
    if (_provider.isLoginSuccess) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => WhatsappApprovalDialog(
          phone: phone,
          userName: 'Ramesh Sharma',
          customerId: '568******0',
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _provider,
      builder: (context, _) {
        final state = _provider.state;
        return CardContainerWidget(
          cardContainerWidgetInfo: CardContainerWidgetInfo(
            padding: const EdgeInsets.all(28),
            backgroundColor: AppColors.white,
            borderRadius: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // ── Title ──────────────────────────────────────────────
                const Text(
                  AppStrings.letsGetStarted,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),

                // ── Track application ──────────────────────────────────
                GestureDetector(
                  onTap: () {},
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text(
                        AppStrings.trackApplication,
                        style: TextStyle(
                          color: AppColors.linkBlue,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        color: AppColors.linkBlue,
                        size: 18,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // ── QR scan card ───────────────────────────────────────
                const QrLoginCard(),
                const SizedBox(height: 16),

                // ── OR divider ─────────────────────────────────────────
                const _OrDivider(),
                const SizedBox(height: 16),

                // ── Mobile number input ────────────────────────────────
                MobileInputField(
                  controller: _phoneController,
                  focusNode: _phoneFocusNode,
                  onChanged: _provider.setPhone,
                  errorText: state.phoneError,
                ),
                const SizedBox(height: 14),

                // ── Identify Using radios ──────────────────────────────
                // ── Identify Using radios ──────────────────────────────
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// 🔵 LABEL
                    const Text(
                      AppStrings.identifyUsing,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 8),

                    /// 🔵 OPTIONS (RESPONSIVE)
                    Row(
                      children: [
                        Expanded(
                          child: _RadioOption(
                            label: AppStrings.dateOfBirth,
                            selected: state.identifyByDob,
                            onTap: () {
                              _identityController.clear();
                              _provider.setIdentifyByDob(true);
                            },
                          ),
                        ),

                        Expanded(
                          child: _RadioOption(
                            label: AppStrings.pan,
                            selected: !state.identifyByDob,
                            onTap: () {
                              _identityController.clear();
                              _provider.setIdentifyByDob(false);
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // ── DOB / PAN field ────────────────────────────────────
                DobInputField(
                  controller: _identityController,
                  isDob: state.identifyByDob,
                  onChanged: _provider.setIdentity,
                  errorText: state.dobError,
                ),
                const SizedBox(height: 16),

                // ── Consent checkbox 1 ─────────────────────────────────
                ConsentCheckbox(
                  value: state.consentData,
                  onChanged: (v) => _provider.setConsentData(v ?? false),
                ),
                const SizedBox(height: 10),

                // ── Consent checkbox 2 ─────────────────────────────────
                ConsentCheckbox(
                  isMarketing: true,
                  value: state.consentMarketing,
                  onChanged: (v) => _provider.setConsentMarketing(v ?? false),
                ),
                const SizedBox(height: 12),

                // ── Please Note ────────────────────────────────────────
                RichText(
                  text: const TextSpan(
                    style: TextStyle(fontSize: 11, color: Colors.black87),
                    children: [
                      TextSpan(
                        text: AppStrings.pleaseNote,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: AppStrings.pleaseNoteBody),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // ── Login button ───────────────────────────────────────
                OtpButton(
                  enabled: state.canLogin,
                  isLoading: state.status == LoginStatus.loading,
                  onPressed: () => _handleLogin(state.phone), // ← simplified
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ── OR divider ─────────────────────────────────────────────────────────────────
class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: Divider()),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            AppStrings.orDivider,
            style: TextStyle(color: Colors.black54, fontSize: 13),
          ),
        ),
        Expanded(child: Divider()),
      ],
    );
  }
}

// ── Radio option ───────────────────────────────────────────────────────────────
class _RadioOption extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _RadioOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? AppColors.hdfcBlue : Colors.grey.shade400,
                width: 2,
              ),
            ),
            child: selected
                ? Center(
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: AppColors.hdfcBlue,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: selected ? AppColors.hdfcBlue : Colors.grey.shade600,
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
