import 'package:flutter/material.dart';
import 'colors.dart';

class AppTextStyles {
  AppTextStyles._();

  static const TextStyle heading1 = TextStyle(
    fontSize: 32, fontWeight: FontWeight.w800,
    color: AppColors.white, height: 1.2,
  );
  static const TextStyle subTitle = TextStyle(
    fontSize: 14, color: Colors.white70,
  );
  static const TextStyle cardTitle = TextStyle(
    fontWeight: FontWeight.w800, fontSize: 16, color: AppColors.navyBlue,
  );
  static const TextStyle bodySmall = TextStyle(
    fontSize: 12, color: AppColors.textLight,
  );
  static const TextStyle link = TextStyle(
    fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.linkBlue,
  );
  static const TextStyle label = TextStyle(
    fontSize: 13, fontWeight: FontWeight.w600, color: Colors.black87,
  );
  static const TextStyle inputText = TextStyle(
    fontSize: 15, color: Colors.black87,
  );
}
