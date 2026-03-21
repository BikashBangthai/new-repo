import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../services/api_service.dart';

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  bool scanned = false;
  bool isTorchOn = false;

  // Zoom levels: 1x = 0.0, 2x = 0.3, 3x = 0.6 (fintech-friendly, not too much)
  final List<double> _zoomLevels = [0.0, 0.3, 0.6];
  final List<String> _zoomLabels = ['1x', '2x', '3x'];
  int _currentZoomIndex = 0;

  static const String loggedInCustomerId = '1001';
  static const String loggedInCustomerName = 'Ramesh Sharma';

  final MobileScannerController controller = MobileScannerController(
    facing: CameraFacing.back,
    torchEnabled: false,
  );

  @override
  void initState() {
    super.initState();
    controller.start();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Future<void> resetScan() async {
    setState(() {
      scanned = false;
      _currentZoomIndex = 0;
    });
    await controller.setZoomScale(0.0);
  }

  // ── Cycle zoom: 1x → 2x → 3x → 1x ──────────────────────────────────────
  Future<void> _cycleZoom() async {
    final nextIndex = (_currentZoomIndex + 1) % _zoomLevels.length;
    setState(() => _currentZoomIndex = nextIndex);
    await controller.setZoomScale(_zoomLevels[nextIndex]);
  }

  // ── Handle scanned QR code ────────────────────────────────────────────────
  Future<void> handleQRCode(String code) async {
    try {
      final uri = Uri.parse(code);
      final qrId = uri.queryParameters['qrId'];
      final journeyId = uri.queryParameters['journeyId'];
      final journeyName =
          uri.queryParameters['journeyName'] ?? 'Loan Against Securities';
      final userAgent = uri.queryParameters['User-Agent'] ?? '';

      if (qrId == null || journeyId == null) {
        _showError('Invalid QR Code. Please scan a valid HDFC Bank QR code.');
        return;
      }

      if (mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const Center(
            child: CircularProgressIndicator(color: Color(0xFF003399)),
          ),
        );
      }

      final result = await ApiService.validateQR(qrId, journeyId);

      if (!mounted) return;
      Navigator.pop(context);

      if (result['status'] == 'VALID') {
        _showApprovalDialog(
          qrId: qrId,
          journeyId: journeyId,
          journeyName: journeyName,
          device: userAgent.isNotEmpty
              ? userAgent
              : result['userAgent'] ?? 'Web Browser',
          location: result['location'] ?? 'Unknown Location',
        );
      } else {
        _showError('QR Status: ${result['status']}. Please try again.');
      }
    } catch (e) {
      if (mounted) Navigator.pop(context);
      _showError('Failed to process QR code. Please try again.');
    }
  }

  void _showError(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.error_outline, color: Colors.red),
            SizedBox(width: 8),
            Text('Error', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Text(message),
        actions: [
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await resetScan();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF003399),
            ),
            child: const Text('OK', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // ── Approval dialog ───────────────────────────────────────────────────────
  void _showApprovalDialog({
    required String qrId,
    required String journeyId,
    required String journeyName,
    required String device,
    required String location,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        Timer? expiryPoller;

        return StatefulBuilder(
          builder: (context, setDialogState) {
            expiryPoller ??= Timer.periodic(const Duration(seconds: 3), (
              t,
            ) async {
              final res = await ApiService.checkStatus(qrId);
              final status = res['status'] as String? ?? '';
              if (status == 'EXPIRED' ||
                  status == 'USED' ||
                  status == 'JOURNEY_EXPIRED') {
                t.cancel();
                if (context.mounted) {
                  Navigator.pop(context);
                  await resetScan();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('⏱ QR code expired. Please scan again.'),
                      backgroundColor: Colors.orange,
                    ),
                  );
                }
              }
            });

            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Colors.white,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // ── Header ────────────────────────────────
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      decoration: const BoxDecoration(
                        color: Color(0xFF003399),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.qr_code_scanner,
                            color: Colors.white,
                            size: 24,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Login Request',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          // ── Customer info ──────────────────
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEEF2FF),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFF003399).withOpacity(0.2),
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF003399),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.person,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Logged in as',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Text(
                                      loggedInCustomerName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                        color: Color(0xFF003399),
                                      ),
                                    ),
                                    Text(
                                      'Cust ID: ****$loggedInCustomerId',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // ── Login details ──────────────────
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Login Request Details',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                _infoRow(Icons.web, 'Service', journeyName),
                                const SizedBox(height: 6),
                                _infoRow(
                                  Icons.location_on,
                                  'Location',
                                  location,
                                ),
                                const SizedBox(height: 6),
                                _infoRow(
                                  Icons.devices,
                                  'Device',
                                  device.length > 35
                                      ? '${device.substring(0, 35)}…'
                                      : device,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),

                          // ── Warning note ───────────────────
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.amber.shade50,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.amber.shade200),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.warning_amber,
                                  color: Colors.amber,
                                  size: 18,
                                ),
                                SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Only approve requests you initiated. If you don\'t recognize this, decline immediately.',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),

                          // ── Approve / Decline buttons ──────
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () async {
                                    expiryPoller?.cancel();
                                    await ApiService.approveQR(
                                      qrId: qrId,
                                      journeyId: journeyId,
                                      approved: false,
                                      customerId: loggedInCustomerId,
                                    );
                                    if (context.mounted) {
                                      Navigator.pop(context);
                                      await resetScan();
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text('❌ Login declined.'),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  },
                                  icon: const Icon(
                                    Icons.close,
                                    color: Colors.red,
                                    size: 18,
                                  ),
                                  label: const Text(
                                    'Decline',
                                    style: TextStyle(color: Colors.red),
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(color: Colors.red),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () async {
                                    expiryPoller?.cancel();
                                    await ApiService.approveQR(
                                      qrId: qrId,
                                      journeyId: journeyId,
                                      approved: true,
                                      customerId: loggedInCustomerId,
                                    );
                                    if (context.mounted) {
                                      Navigator.pop(context);
                                      await resetScan();
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            '✅ Login approved! Web app will redirect.',
                                          ),
                                          backgroundColor: Colors.green,
                                        ),
                                      );
                                    }
                                  },
                                  icon: const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                  label: const Text(
                                    'Approve',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF00A550),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: const Color(0xFF003399)),
        const SizedBox(width: 8),
        SizedBox(
          width: 65,
          child: Text(
            '$label:',
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(fontSize: 12, color: Colors.black87),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          'Scan QR Code',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF003399),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          // ── Camera ────────────────────────────────────────
          MobileScanner(
            controller: controller,
            onDetect: (barcodeCapture) async {
              if (scanned) return;
              final code = barcodeCapture.barcodes.first.rawValue;
              if (code != null) {
                scanned = true;
                await handleQRCode(code);
              }
            },
          ),

          // ── Dark overlay with cutout ───────────────────────
          CustomPaint(size: Size.infinite, painter: _ScannerOverlayPainter()),

          // ── Scan border ────────────────────────────────────
          Center(
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),

          // ── Animated scan line ─────────────────────────────
          Center(
            child: SizedBox(width: 260, height: 260, child: _ScannerLine()),
          ),

          // ── Instruction text ───────────────────────────────
          const Positioned(
            bottom: 180,
            left: 0,
            right: 0,
            child: Text(
              'Align the QR code within the frame',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
                letterSpacing: 0.5,
              ),
            ),
          ),

          // ── Zoom button (1x → 2x → 3x cycle) ─────────────
          Positioned(
            bottom: 100,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: _cycleZoom,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withOpacity(0.5),
                    border: Border.all(
                      color: _currentZoomIndex == 0
                          ? Colors.white54
                          : Colors.white,
                      width: _currentZoomIndex == 0 ? 1.5 : 2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      _zoomLabels[_currentZoomIndex],
                      style: TextStyle(
                        color: _currentZoomIndex == 0
                            ? Colors.white70
                            : Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── Torch button ───────────────────────────────────
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: IconButton(
              onPressed: () {
                setState(() => isTorchOn = !isTorchOn);
                controller.toggleTorch();
              },
              icon: Icon(
                isTorchOn ? Icons.flash_on : Icons.flash_off,
                color: Colors.white,
                size: 32,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScannerOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black.withOpacity(0.65);
    final fullRect = Rect.fromLTWH(0, 0, size.width, size.height);
    const boxSize = 260.0;
    final cutout = Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2),
      width: boxSize,
      height: boxSize,
    );
    final path = Path()
      ..addRect(fullRect)
      ..addRRect(RRect.fromRectAndRadius(cutout, const Radius.circular(16)))
      ..fillType = PathFillType.evenOdd;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class _ScannerLine extends StatefulWidget {
  @override
  State<_ScannerLine> createState() => _ScannerLineState();
}

class _ScannerLineState extends State<_ScannerLine>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (_, __) => Align(
        alignment: Alignment(0, controller.value * 2 - 1),
        child: Container(height: 2, color: const Color(0xFF003399)),
      ),
    );
  }
}
