import 'package:flutter/material.dart';
import 'package:loan_against_security/core/constants/colors.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;

    return Container(
      width: double.infinity,
      color: AppColors.navyBlue,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 16 : 40,
            vertical: isMobile ? 10 : 20,
          ),

          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// TOP ROW (logo + shield)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Image.asset("assets/images/hdfc_logo.png", height: 28),
                        Image.asset("assets/images/shieldfull.png", height: 28),
                      ],
                    ),

                    const SizedBox(height: 6),

                    /// TITLE BELOW (FULL WIDTH)
                    const Text(
                      "Loan against Securities",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                )
              ///  DESKTOP
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset("assets/images/hdfc_logo.png", height: 40),
                        const SizedBox(width: 24),
                        Container(height: 30, width: 1, color: Colors.white),
                        const SizedBox(width: 24),
                        const Text(
                          "Loan against Securities",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    Image.asset("assets/images/shieldfull.png", height: 48),
                  ],
                ),
        ),
      ),
    );
  }
}
