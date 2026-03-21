import 'package:flutter/material.dart';
import '../utils/colors.dart';
import 'feature_card.dart';
import 'login_section.dart';
import 'bottom_nav_section.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: TopNotchClipper(),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(20, 105, 20, 20),
        decoration: BoxDecoration(gradient: AppColors.featureContainerGradient),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text(
                "Frequently used features & special offers at your fingertips",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 20),

              // Feature Cards
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  FeatureCard(
                    icon: Icons.send,
                    title: "SEND MONEY",
                    iconColor: Color(0xFF50C878),
                    textColor: Color(0xFF50C878),
                  ),

                  FeatureCard(
                    icon: Icons.receipt_long,
                    title: "PAY BILLS",
                    iconColor: Color(0xFFFFD700),
                    textColor: Color(0xFFFFD700),
                  ),

                  FeatureCard(
                    icon: Icons.grid_view,
                    title: "PRODUCTS & SERVICES",
                    iconColor: Color(0xFFAB47BC),
                    textColor: Color(0xFFAB47BC),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              const LoginSection(),

              const SizedBox(height: 10),

              const BottomNavSection(),
            ],
          ),
        ),
      ),
    );
  }
}

class TopNotchClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    double notchRadius = 65;
    double smoothness = 22;
    double notchDepth = 5;
    double cornerRadius = 30;
    double center = size.width / 2;

    // Top rounded corner
    path.moveTo(0, cornerRadius);

    path.quadraticBezierTo(0, 0, cornerRadius, 0);

    // Move toward notch
    path.lineTo(center - notchRadius - smoothness, 0);

    // Smooth entry curve
    path.quadraticBezierTo(
      center - notchRadius,
      0,
      center - notchRadius,
      notchDepth,
    );

    // Notch arc
    path.arcToPoint(
      Offset(center + notchRadius, notchDepth),
      radius: Radius.circular(notchRadius),
      clockwise: false,
    );

    // Smooth exit curve
    path.quadraticBezierTo(
      center + notchRadius,
      0,
      center + notchRadius + smoothness,
      0,
    );

    path.lineTo(size.width - cornerRadius, 0);

    // Top right rounded corner
    path.quadraticBezierTo(size.width, 0, size.width, cornerRadius);

    // Bottom edges
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);

    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
