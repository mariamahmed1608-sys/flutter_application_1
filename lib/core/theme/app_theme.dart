import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF0F2744);       // الكحلي الأساسي
  static const Color primaryLight = Color(0xFF1C3D63);  // كحلي فاتح
  static const Color brandTint = Color(0xFFEEF3F8);     // خلفية الكروت الفاتحة
  static const Color background = Color(0xFFF7F9FA);    // خلفية التطبيق
  static const Color surface = Color(0xFFFFFFFF);       // الأبيض
  static const Color textPrimary = Color(0xFF0F2744);   // لون الكلام الأساسي
  static const Color textSecondary = Color(0xFF5A6577); // لون الكلام الرمادي
  static const Color border = Color(0xFFD6DEE8);        // لون حدود الخانات
  static const Color disabled = Color(0xFFD9E1EB);      // لون الزرار المقفول
  
  // ألوان الحالات (الصح والغلط وقوة الباسورد)
  static const Color success = Color(0xFF2E7D32);       // الأخضر
  static const Color successLight = Color(0xFFE8F5E9);  // خلفية خضراء فاتحة
  static const Color error = Color(0xFFD32F2F);         // الأحمر
  static const Color errorLight = Color(0xFFFFEBEE);    // خلفية حمراء فاتحة
  static const Color warning = Color(0xFFF57C00);       // البرتقالي (باسورد متوسط)
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.surface,
      fontFamily: 'Alexandria',
    );
  }
}
