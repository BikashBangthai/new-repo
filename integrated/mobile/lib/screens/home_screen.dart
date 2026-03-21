import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../widgets/header_section.dart';
import '../widgets/features_section.dart';
import '../widgets/qr_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: BoxDecoration(
              gradient: AppColors.backgroundGradient,
            ),
          ),

          // Main Content
          SafeArea(
            child: Column(
              children: const [
                SizedBox(height: 20),
                HeaderSection(),
                SizedBox(height: 130),
                Expanded(
                  child: FeaturesSection(),
                ),
              ],
            ),
          ),

          // Floating QR Button
          const Positioned(
            top: 300,
            left: 0,
            right: 0,
            child: Center(
              child: QrButton(),
            ),
          ),
        ],
      ),
    );
  }
}