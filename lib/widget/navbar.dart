import 'package:hhc/screen/heart_dieases.dart';
import 'package:flutter/material.dart';
import '../screen/HOME.dart';
import '../screen/advice.dart';
import '../screen/setting.dart';
import '../screen/records.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  // تعيين التبويب الافتراضي إلى "أمراض القلب" (التبويب الثالث)
  int _selectedIndex = 2;

  // قائمة الشاشات المرتبطة بالتبويبات
  final _screens = [
    const SettingScreen(),
    const HeartDiseasesScreen(),
    const HeartRateScreen(),
    const RecommendationsScreen(),
    const HistoryPage(), // نشاطي
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _screens[_selectedIndex], // عرض الشاشة الحالية بناءً على التبويب المحدد
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red[300],
        unselectedItemColor: Colors.blueGrey,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "أنا",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.heart_broken_rounded),
            label: "أمراض القلب",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fingerprint),
            label: "القياس",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "معلومات",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            label: "نشاطي",
          ),
        ],
      ),
    );
  }
}
