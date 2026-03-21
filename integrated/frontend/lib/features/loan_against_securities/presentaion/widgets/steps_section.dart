import 'package:flutter/material.dart';
import 'package:design_kit/design_kit.dart';
import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/constants/app_strings.dart';

class StepsSection extends StatelessWidget {
  const StepsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      info: CardInfo(
        backgroundColor: AppColors.stepsbgOuter,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        child: Column(
          mainAxisSize: MainAxisSize.min, // ✅ keeps card compact
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 TITLE
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Text(
                AppStrings.stepsTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
            ),

            /// 🔹 INNER CARD
            Container(
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F4FF),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  _StepIconRow(
                    icon: Icons.description_outlined,
                    title: AppStrings.step1Title,
                    subtitle: AppStrings.step1Sub,
                  ),
                  SizedBox(height: 14),
                  _StepIconRow(
                    icon: Icons.currency_rupee,
                    title: AppStrings.step2Title,
                    subtitle: AppStrings.step2Sub,
                  ),
                  SizedBox(height: 14),
                  _StepIconRow(
                    icon: Icons.article_outlined,
                    title: AppStrings.step3Title,
                    subtitle: AppStrings.step3Sub,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// ✅ STEP ROW (FINAL FIXED VERSION)
////////////////////////////////////////////////////////////

class _StepIconRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _StepIconRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 52), // ✅ equal row height
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center, // ✅ center alignment
        children: [
          /// 🔹 ICON
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: Color(0xFF6B7FD4),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 18),
          ),

          const SizedBox(width: 12),

          /// 🔹 TEXT
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
