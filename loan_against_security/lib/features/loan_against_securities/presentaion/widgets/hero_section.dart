import 'package:flutter/material.dart';
import 'package:design_kit/design_kit.dart';
import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/constants/text_styles.dart';
import '../../../../../../core/constants/app_strings.dart';
import '../../../../../../core/constants/breakpoints.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = AppBreakpoints.isMobile(width);
    final isTablet = AppBreakpoints.isTablet(width);

    if (isMobile) return const _MobileHero();
    if (isTablet) return const _TabletHero();
    return const _DesktopHero();
  }
}

// ── Desktop ───────────────────────────────────────────────────────────────────
class _DesktopHero extends StatelessWidget {
  const _DesktopHero();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Stack(
        children: [
          Positioned(
            left: 250,
            top: -50,
            bottom: 0,
            child: Image.asset(
              'assets/images/women.png',
              height: 320,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            left: 500,
            top: 30,
            right: 0,
            child: _HeroTextContent(
              titleStyle: AppTextStyles.heading1,
              bannerWidth: 300,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Tablet ────────────────────────────────────────────────────────────────────
class _TabletHero extends StatelessWidget {
  const _TabletHero();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: -20,
            bottom: 0,
            child: Image.asset(
              'assets/images/women.png',
              height: 240,
              fit: BoxFit.contain,
            ),
          ),
          Positioned(
            left: 160,
            top: 20,
            right: 0,
            child: _HeroTextContent(
              titleStyle: AppTextStyles.heading1.copyWith(fontSize: 24),
              bannerWidth: 260,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Mobile ────────────────────────────────────────────────────────────────────
class _MobileHero extends StatelessWidget {
  const _MobileHero();

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 320),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            'assets/images/women.png',
            height: 280,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 16),
          _HeroTextContent(
            titleStyle: AppTextStyles.heading1.copyWith(fontSize: 22),
            bannerWidth: double.infinity,
            centered: true,
          ),
        ],
      ),
    );
  }
}

// ── Shared hero text content ──────────────────────────────────────────────────
class _HeroTextContent extends StatelessWidget {
  final TextStyle titleStyle;
  final double bannerWidth;
  final bool centered;

  const _HeroTextContent({
    required this.titleStyle,
    required this.bannerWidth,
    this.centered = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: centered
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.needFunds,
          textAlign: centered ? TextAlign.center : TextAlign.start,
          style: AppTextStyles.subTitle,
        ),
        const SizedBox(height: 12),
        Text(
          AppStrings.loanTitle,
          textAlign: centered ? TextAlign.center : TextAlign.start,
          style: titleStyle,
        ),
        const SizedBox(height: 28),
        CustomBanner(
          info: BannerInfo(
            width: bannerWidth == double.infinity ? null : bannerWidth,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            backgroundColor: AppColors.accentTeal,
            borderRadius: BorderRadius.circular(40),
            textSpans: [
              TextSpan(
                text: AppStrings.shares,
                style: const TextStyle(
                  color: AppColors.hdfcBlue,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              const TextSpan(
                text: ' | ',
                style: TextStyle(color: AppColors.hdfcBlue, fontSize: 16),
              ),
              TextSpan(
                text: AppStrings.mutualFunds,
                style: const TextStyle(
                  color: AppColors.hdfcBlue,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
              const TextSpan(
                text: ' | ',
                style: TextStyle(color: AppColors.hdfcBlue, fontSize: 16),
              ),
              TextSpan(
                text: AppStrings.insurance,
                style: const TextStyle(
                  color: AppColors.hdfcBlue,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
