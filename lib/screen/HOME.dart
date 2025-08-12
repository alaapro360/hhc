import 'package:flutter/material.dart';
import 'package:hhc/screen/measure/home1.dart'; // استبدل بواجهة القياس

class HeartRateScreen extends StatefulWidget {
  const HeartRateScreen({super.key});

  @override
  _HeartRateScreenState createState() => _HeartRateScreenState();
}

class _HeartRateScreenState extends State<HeartRateScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.4).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const SizedBox(height: 50),
          _buildTitle(),
          const SizedBox(height: 50),
          _buildMeasurementGuide(context), // جعل الأيقونة منخفضة قليلاً
          const Spacer(),
          _buildPulsingHeartButton(context),
          const Spacer(),
          // إضافة الصورة هنا
          _buildImage(),
        ],
      ),
    );
  }

  /// 🔹 العنوان في المنتصف
  Widget _buildTitle() {
    return const Center(
      child: Text(
        "قياس",
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  }

  /// 🔹 "طريقة القياس" منخفضة قليلاً عن العنوان
  Widget _buildMeasurementGuide(BuildContext context) {
    return GestureDetector(
      onTap: () => _showMeasurementGuide(context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.fingerprint_outlined,
            color: Colors.redAccent, // تغيير لون الأيقونة
            size: 35,
          ),
          const SizedBox(width: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2), // لون الخلفية
              borderRadius: BorderRadius.circular(30), // تدوير الحواف
              border: Border.all(
                color: Colors.red.shade100, // لون الحواف
              ),
            ),
            child: Text(
              "طريقة القياس",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.red.shade300, // لون النص
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔹 زر القلب النابض مع كلمة "القياس" داخل أيقونة القلب
  Widget _buildPulsingHeartButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => HomePage()));
      },
      child: SizedBox(
        width: 250,
        height: 250,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // حلقات متلاشية حول القلب
            for (double i = 1; i <= 2; i++)
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Opacity(
                    opacity: 1 - (_controller.value / i),
                    child: Container(
                      width: _controller.value * i * 150,
                      height: _controller.value * i * 150,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: Colors.pink
                                .withOpacity(0.5 - _controller.value / 2),
                            width: 2),
                      ),
                    ),
                  );
                },
              ),

            // القلب الرئيسي مع كلمة "القياس" داخل الأيقونة
            Transform.scale(
              scale: _pulseAnimation.value,
              child: Container(
                width: 150,
                height: 150,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.pink,
                ),
                child: const Center(
                  child: Icon(
                    Icons.favorite,
                    color: Colors.white,
                    size: 110,
                  ),
                ),
              ),
            ),

            // نص "القياس" داخل القلب
            Positioned(
              child: Text(
                "القياس",
                style: TextStyle(
                  color: Colors.red[300],
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 إضافة الصورة
  Widget _buildImage() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Image.asset(
          'assets/one.png', // استبدل بمسار الصورة لديك
          fit: BoxFit.contain, // لجعل الصورة تتكيف مع المساحة المتاحة
        ),
      ),
    );
  }

  /// 🔹 نافذة منبثقة لشرح طريقة القياس
  void _showMeasurementGuide(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: Colors.red.shade200,
            ),
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // صورة التوضيح
                    Image.asset(
                      'assets/HRV_simplified_6.webp',
                      // استبدل بمسار الصورة لديك
                      height: 200,
                    ),
                    const SizedBox(height: 10),

                    // عنوان طريقة القياس
                    const Text(
                      "طريقة القياس",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 10),

                    // الشرح
                    const Directionality(
                      textDirection: TextDirection.rtl,
                      child: Text(
                        "قم بتغطية عدسة الكاميرا بأحد أطراف أصابعك. استمر في تغطيتها حتى ينتهي القياس!",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // تعريف
                    const Text(
                      "تعريف",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 10),

                    // تفاصيل القياس
                    const Directionality(
                      textDirection: TextDirection.rtl,
                      child: Text(
                        "• نقوم بقياس معدل نبضات قلبك عن طريق اكتشاف التغيرات الطفيفة في لون وسطوع أطراف أصابعك.\n"
                            "• ابقَ في مكان به نور ساطع أو شغّل المصباح لجعل قراءتك دقيقة.\n"
                            "• قم بتغطية عدسة الكاميرا بأحد أطراف أصابعك (ليس المصباح، فهو ساخن!). سيتحول لون إطار العرض إلى اللون الأحمر.\n"
                            "• استرخ وابقَ ثابتًا حتى ينتهي القياس.",
                        textAlign: TextAlign.right,
                        style: TextStyle(fontSize: 14),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // زر الفهم
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade300,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 50,
                          vertical: 12,
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text(
                        "!فهمت",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ],
                ),
              ),

              // زر الإغلاق أعلى يسار النافذة
              Positioned(
                top: 10,
                left: 10,
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    width: 35,
                    height: 35,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.withOpacity(0.3), // لون شفاف
                    ),
                    child: const Center(
                      child: Icon(Icons.close, color: Colors.black, size: 20),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}