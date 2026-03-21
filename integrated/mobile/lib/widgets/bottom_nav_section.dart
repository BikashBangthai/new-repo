import 'package:flutter/material.dart';
import 'package:mobile/screens/progress_page.dart';
import '../utils/colors.dart';

class BottomNavSection extends StatelessWidget {
  const BottomNavSection({super.key});

  Widget navItem(BuildContext context, String title, IconData icon) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => ProgressPage()),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.softWhite, size: 22),
          const SizedBox(height: 6),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.softWhite,
              fontSize: 11,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          navItem(context, "MAINTENANCE", Icons.build_outlined),
          navItem(context, "REACH US", Icons.headset_mic_outlined),
          navItem(context, "MORE", Icons.menu),
        ],
      ),
    );
  }
}
