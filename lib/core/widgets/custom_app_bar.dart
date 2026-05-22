import 'package:flutter/material.dart';

import '../app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final List<Widget>?
  actions; // في حال رغبتِ بإضافة أيقونات جهة اليسار (مثل أيقونة الإشعارات)

  const CustomAppBar({
    Key? key,
    required this.title,
    this.showBackButton =
        true, // افتراضياً يظهر زر الرجوع إذا انتقلنا لشاشة داخلية
    this.actions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.textDark,
          fontSize: 18,
          fontWeight: FontWeight.bold,
          fontFamily: 'Cairo',
        ),
      ),
      centerTitle: true, // لجعل العنوان في المنتصف بشكل متناسق
      backgroundColor: AppColors
          .background, // الخلفية البيضاء النقية المتناسقة مع شريطك السفلي
      elevation:
          0, // إلغاء الظل الثقيل الافتراضي ليكون التصميم مسطحاً وأنيقاً (KISS Clean Design)
      // إضافة خط سفلي رفيع جداً يفصل الـ AppBar عن محتوى الشاشة (اختياري، يماثل الخط فوق الشريط السفلي)
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1.0),
        child: Container(color: Colors.grey.shade100, height: 1.0),
      ),

      // التحكم في ظهور وتصميم زر الرجوع الخلفي
      automaticallyImplyLeading: false,
      leading: showBackButton && Navigator.canPop(context)
          ? IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: AppColors.textDark,
                size: 20,
              ),
              onPressed: () => Navigator.pop(context),
            )
          : null,

      actions: actions,
    );
  }

  // تحديد الارتفاع القياسي للـ AppBar في فلاتر
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
