import 'package:flutter/material.dart';
import 'package:hhc/screen/login.dart';
import 'package:hhc/screen/sgin_up.dart';
import 'package:hhc/widget/navbar.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 15),

              // زر تخطي
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Navbar()),
                    );
                  },
                  child: const Text(
                    "تخطي",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 90),

              // صورة العرض بحجم متناسق
              ClipRRect(
                borderRadius: BorderRadius.circular(size.width * 0.2),
                child: Image.asset(
                  "assets/istockphoto-1652765456-612x612.jpg",
                  width: size.width * 0.4, // 40% من عرض الشاشة
                  height: size.width * 0.4, // 40% من عرض الشاشة
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 30),

              // نصوص ترحيبية بحجم متناسق
              Text(
                "مرحباً بك في تطبيق",
                style: TextStyle(
                  color: Colors.red[300],
                  fontSize: size.width * 0.05, // 5% من عرض الشاشة
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Cairo',
                ),
              ),
              const SizedBox(height: 10),

              Text(
                "HEART HEALTH CARE",
                style: TextStyle(
                  color: Colors.red[300],
                  fontSize: size.width * 0.08, // 8% من عرض الشاشة
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                  wordSpacing: 2,
                  fontFamily: 'Cairo',
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 40),

              // أزرار تسجيل الدخول وإنشاء حساب
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildButton(context, "تسجيل دخول", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  }, size),

                  _buildButton(context, "إنشاء حساب", () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignUpScreen()),
                    );
                  }, size),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // دالة لإنشاء زر مع استجابة لحجم الشاشة
  Widget _buildButton(BuildContext context, String text, VoidCallback onTap, Size size) {
    return Material(
      color: Colors.red[300],
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: size.height * 0.015, // نسبة من ارتفاع الشاشة
            horizontal: size.width * 0.1, // نسبة من عرض الشاشة
          ),
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: size.width * 0.05, // حجم متناسق
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
          ),
        ),
      ),
    );
  }
}
