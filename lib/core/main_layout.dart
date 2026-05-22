import 'package:flutter/material.dart';
import 'package:store_project/screens/empty_screen.dart';

import '../screens/categories_screen.dart';
import 'app_colors.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({Key? key}) : super(key: key);

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0; // لتبدأ الشاشة من "الرئيسية" جهة اليمين

  // مصفوفة الشاشات الأربعة الحقيقية لمشروعك
  final List<Widget> _screens = [
    const EmptyScreen(title: 'الرئيسية'),
    const CategoriesScreen(),
    const EmptyScreen(title: 'السلة'),
    const EmptyScreen(title: 'حسابي'), // 4. حسابي
  ];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection:
          TextDirection.rtl, // لضمان الترتيب العربي الصحيح من اليمين لليسار
      child: Scaffold(
        body: _screens[_selectedIndex],
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(
                color: Colors
                    .grey
                    .shade200, // خط علوي خفيف يفصل الشريط عن الشاشة كما بالصورة
                width: 1,
              ),
            ),
          ),
          child: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            // استخدام الألوان الموحدة المعتمدة لتصميم الواجهة
            backgroundColor: AppColors.background,
            selectedItemColor: AppColors
                .primary, // اللون الداكن للأيقونة النشطة المستوحى من أزرار تطبيقك
            unselectedItemColor:
                AppColors.textGrey, // اللون الرمادي للأيقونات غير النشطة
            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              fontFamily: 'Cairo',
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 11,
              fontFamily: 'Cairo',
            ),
            type: BottomNavigationBarType
                .fixed, // يضمن ثبات الأبعاد وظهور النصوص الـ 4 معاً
            // العناصر الأربعة المتطابقة تماماً مع تصميم واجهتك الحقيقية المرسلة بالصورة
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'الرئيسية',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.grid_view_outlined),
                activeIcon: Icon(Icons.grid_view_rounded),
                label: 'الفئات',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.shopping_cart_outlined),
                activeIcon: Icon(Icons.shopping_cart),
                label: 'السلة',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'حسابي',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
