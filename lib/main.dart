import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // مكتبة Firebase Core
import 'package:hhc/screen/start.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hhc/widget/navbar.dart';

void main() async {
  // تأكد من تهيئة أدوات Flutter
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة Firebase
  await Firebase.initializeApp();

  runApp(
      const Project());
}

class Project extends StatelessWidget {
  const Project({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690), // حجم التصميم الأساسي
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
        home: SplashScreen(),
              routes: {
                '/main': (context) => const Navbar(),
              }
        );

      },
    );
  }
}
