import 'package:flutter/material.dart';

import '../heart_dieases.dart';



class Heart4Screen extends StatefulWidget {
  @override
  _SurveyScreenState createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<Heart4Screen> {
  final List<String> questions = [
    "هل تشعر بضيق في التنفس، خاصة أثناء النشاط البدني أو عند الاستلقاء؟",
    "هل تعاني من تعب أو إرهاق مستمر دون سبب واضح؟",
    "هل تعاني من ألم أو انزعاج في الصدر، خاصة أثناء المجهود؟",
    "هل تشعر بخفقان في القلب أو عدم انتظام ضرباته؟",
    "هل سبق لك أن تعرضت للإغماء أو شعرت بدوخة مفاجئة؟",
    "هل لاحظت تورمًا في الساقين أو الكاحلين أو القدمين؟",
    "هل اكتسبت وزنًا سريعًا دون سبب واضح؟",
    "هل تجد صعوبة في أداء الأنشطة اليومية مقارنة بالسابق؟",
    "هل تعاني من سعال جاف مستمر، خاصة عند الاستلقاء؟",
    "هل أخبرك طبيب سابقًا أنك تعاني من 'نفخة قلبية' أو أصوات غير طبيعية في القلب؟",
  ];

  int currentQuestionIndex = 0;
  int yesCount = 0;

  void _answerQuestion(bool answer) {
    if (answer) {
      yesCount++;
    }

    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      _showResult(context);
    }
  }

  void _showResult(BuildContext context) {
    String resultMessage;
    Color textColor;
    String imagePath;

    if (yesCount >= 5) {
      resultMessage = "قد يكون من الضروري استشارة طبيب قلب بشكل عاجل";
      textColor = Colors.red.shade300;
      imagePath = "assets/heart-attack (1).png"; // استبدل بمسار الصورة
    } else if (yesCount >= 3) {
      resultMessage = "من المستحسن مراجعة الطبيب لإجراء الفحوصات اللازمة";
      textColor = Colors.orange.shade300;
      imagePath = "assets/heart-attack (2).png"; // استبدل بمسار الصورة
    } else {
      resultMessage = "حالتك تبدو طبيعية، لكن لا تتردد في مراجعة الطبيب عند الحاجة";
      textColor = Colors.green.shade300;
      imagePath = "assets/healthy.png"; // استبدل بمسار الصورة
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // أيقونة الإغلاق
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: Icon(Icons.close, size: 26, color: Colors.grey),
                  onPressed: () => Navigator.pop(context),
                ),
              ),

              // صورة توضيحية
              Image.asset(imagePath, height: 120),
              const SizedBox(height: 15),

              // رسالة النتيجة
              Text(
                resultMessage,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),

              const SizedBox(height: 25),

              // 🔄 زر إعادة الاستبيان
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.red.shade300,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    _resetSurvey();
                  },
                  child: const Text("إعادة الاستبيان", style: TextStyle(fontSize: 18, color: Colors.white)),
                ),
              ),

              const SizedBox(height: 15),

              // ❌ زر العودة إلى القائمة الرئيسية
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    side: BorderSide(color: Colors.redAccent, width: 2),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => HeartDiseasesScreen()),
                    );
                  },
                  child: const Text("العودة", style: TextStyle(fontSize: 18, color: Colors.redAccent)),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void _resetSurvey() {
    setState(() {
      currentQuestionIndex = 0;
      yesCount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white38,
        title: const Text("  صمامات القلب",
          style: TextStyle(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                Text(
                  "السؤال ${currentQuestionIndex + 1} من ${questions.length}",
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 100),

                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      questions[currentQuestionIndex],
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                /// 🟢 **أزرار الإجابة (نعم / لا)**
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildAnswerButton("نعم", Colors.red.shade300, true),
                      const SizedBox(height: 16),
                      _buildAnswerButton("لا", Colors.grey, false),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// 🔘 **دالة إنشاء زر الإجابة**
  Widget _buildAnswerButton(String text, Color color, bool answer) {
    return SizedBox(
      width: double.infinity, // جعل الأزرار بعرض الشاشة بالكامل
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(
              12)),
        ),
        onPressed: () => _answerQuestion(answer),
        child: Text(text,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ),
    );
  }
}