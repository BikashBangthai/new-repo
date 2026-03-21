import 'package:flutter/material.dart';
import '../../data/models/footer_link_item.dart';
import '../widgets/header_section.dart';
import '../widgets/footer_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/steps_section.dart';
import '../widgets/requirements_section.dart';
import '../widgets/login_card.dart';

class LoanLoginPage extends StatelessWidget {
  const LoanLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🔵 BACKGROUND CURVE
          Positioned(
            top: -220,
            left: 0,
            right: 0,
            child: Image.asset(
              "assets/images/frame curve.png",
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Positioned.fill(
            child: Align(
              alignment: Alignment.centerRight,
              child: FractionallySizedBox(
                widthFactor: MediaQuery.of(context).size.width < 600
                    ? 0.0
                    : 0.35,
                child: Image.asset(
                  "assets/images/Rectangle 15.png",
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          /// ✅ MAIN CONTENT
          SafeArea(
            // 🔥 ADDED (important for web/mobile)
            child: Column(
              children: [
                /// 🔵 HEADER (NO Positioned now)
                const HeaderSection(),

                /// 🔵 BODY
                Expanded(
                  child: SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 16,
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth > 820;

                        return isWide
                            ? const _WideLayout()
                            : const _NarrowLayout();
                      },
                    ),
                  ),
                ),

                /// 🔵 FOOTER
                AppFooter(
                  copyrightText: '© Copyright HDFC Bank Ltd.',
                  links: [
                    FooterLinkItem(label: 'Privacy', onTap: () {}),
                    FooterLinkItem(label: 'Contact Us', onTap: () {}),
                    FooterLinkItem(label: 'Sachet', onTap: () {}),
                    FooterLinkItem(label: 'Make a Complaint', onTap: () {}),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// ✅ DESKTOP / TABLET LAYOUT
////////////////////////////////////////////////////////////

class _WideLayout extends StatelessWidget {
  const _WideLayout();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// 🔵 LEFT SIDE
        Expanded(
          flex: 6,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeroSection(),

              const SizedBox(height: 32),

              /// 🔥 EQUAL HEIGHT CARDS
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: const [
                    Expanded(child: StepsSection()),
                    SizedBox(width: 16),
                    Expanded(child: RequirementsSection()),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 32),

        /// 🔵 RIGHT SIDE (LOGIN CARD)
        Expanded(
          flex: 4,
          child: Align(
            // 🔥 better than Center for control
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: const LoginCard(),
            ),
          ),
        ),
      ],
    );
  }
}

////////////////////////////////////////////////////////////
/// ✅ MOBILE LAYOUT
////////////////////////////////////////////////////////////

class _NarrowLayout extends StatelessWidget {
  const _NarrowLayout();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HeroSection(),
        SizedBox(height: 24),

        LoginCard(),
        SizedBox(height: 24),

        StepsSection(),
        SizedBox(height: 16),

        RequirementsSection(),
      ],
    );
  }
}
