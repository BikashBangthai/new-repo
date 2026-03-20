import 'package:flutter/material.dart';
import 'package:design_kit/design_kit.dart';
import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/constants/app_strings.dart';

class RequirementsSection extends StatelessWidget {
  const RequirementsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      info: CardInfo(
        padding: const EdgeInsets.all(20),
        backgroundColor: AppColors.preReqBg,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        child: Column(
          mainAxisSize: MainAxisSize.min, // ✅ KEY FIX
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TITLE
            Text(
              AppStrings.prereqTitle,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 16,
                color: AppColors.navyBlue,
              ),
            ),

            const SizedBox(height: 20),

            /// 🔥 TOP 3 TILES (AUTO LAYOUT)
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: const [
                _PrereqTile(
                  icon: Icons.person_outline,
                  iconColor: Colors.red,
                  prefix: AppStrings.prereq1,
                  bold: AppStrings.prereq1Bold,
                ),
                _PrereqTile(
                  icon: Icons.home_outlined,
                  iconColor: Colors.red,
                  prefix: AppStrings.prereq2,
                  bold: AppStrings.prereq2Bold,
                ),
                _PrereqTile(
                  icon: Icons.currency_rupee,
                  iconColor: Colors.red,
                  prefix: AppStrings.prereq3,
                  bold: AppStrings.prereq3Bold,
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// 🔥 BOTTOM TILE (COMPACT FULL WIDTH)
            _PrereqTile(
              icon: Icons.smartphone,
              iconColor: Colors.red,
              prefix: AppStrings.prereq4,
              bold: AppStrings.prereq4Bold,
              horizontal: true,
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// ✅ TILE WIDGET (FIXED)
////////////////////////////////////////////////////////////

class _PrereqTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String prefix;
  final String bold;
  final bool horizontal;

  const _PrereqTile({
    required this.icon,
    required this.iconColor,
    required this.prefix,
    required this.bold,
    this.horizontal = false,
  });

  Widget get _text => RichText(
    textAlign: horizontal ? TextAlign.left : TextAlign.center,
    text: TextSpan(
      children: [
        TextSpan(
          text: prefix,
          style: const TextStyle(color: Colors.black87, fontSize: 12),
        ),
        TextSpan(
          text: bold,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),

      /// ✅ PREVENT OVER-STRETCH / TOO SMALL
      constraints: const BoxConstraints(minWidth: 100),

      decoration: BoxDecoration(
        color: const Color(0xFFF5F7FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200, width: 1),
      ),

      child: horizontal
          ? Row(
              mainAxisSize: MainAxisSize.min, // ✅ IMPORTANT
              children: [
                Icon(icon, color: iconColor, size: 26),
                const SizedBox(width: 12),
                Flexible(child: _text),
              ],
            )
          : Column(
              mainAxisSize: MainAxisSize.min, // ✅ IMPORTANT
              children: [
                Icon(icon, color: iconColor, size: 26),
                const SizedBox(height: 6),
                _text,
              ],
            ),
    );
  }
}
