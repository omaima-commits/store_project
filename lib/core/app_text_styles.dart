import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  // العناوين الكبيرة (مثل معلومات الشحن)
  static const TextStyle heading1 = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  // العناوين الفرعية وحقول الإدخال
  static const TextStyle bodyBold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  // المجموع الكلي والأرقام الهامة
  static final TextStyle priceStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColors.accentBlue,
  );
}
