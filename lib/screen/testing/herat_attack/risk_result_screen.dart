import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../heart_dieases.dart';
import 'question_provider.dart';
import 'user_selection_screen.dart';

class RiskResultScreen extends StatelessWidget {
  const RiskResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    int riskLevel = Provider.of<QuestionProvider>(context, listen: false).calculateRiskLevel();

    // 🖼️ تحديد الرسالة، اللون، والصورة بناءً على مستوى الخطر
    String message;
    Color color;
    String imagePath;

    if (riskLevel == 3) {
      message = "خطر مرتفع! يُرجى استشارة الطبيب فورًا، يمكنك الاتصال بالطوارئ يجب ان تصل الى المستشفى في أقل من ساعتين من بداية الألم";
      color = Colors.red;
      imagePath = "assets/heart-attack (1).png";
    } else if (riskLevel == 2) {
      message = "خطر متوسط، يُفضل مراجعة الطبيب.";
      color = Colors.orange;
      imagePath = "assets/heart-attack (2).png";
    } else {
      message = "حالتك مطمئنة، لكن يُفضل المتابعة مع الطبيب عند الحاجة.";
      color = Colors.green;
      imagePath = "assets/healthy.png";
    }

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("نتيجة التقييم", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          double screenWidth = constraints.maxWidth;
          double screenHeight = constraints.maxHeight;
          double buttonWidth = screenWidth * 0.8; // ضبط عرض الزرين ليكون متناسقًا

          return Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.08),
            child: Column(
              children: [
                // جعل الـ Card دائمًا في وسط الشاشة
                Expanded(
                  child: Center(
                    child: Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      elevation: 4,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: screenHeight * 0.04,
                          horizontal: screenWidth * 0.06,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // 🖼️ صورة تعبيرية للحالة
                            Image.asset(imagePath, height: screenHeight * 0.15),
                            const SizedBox(height: 15),

                            // 📝 رسالة التقييم
                            Text(
                              message,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: screenWidth * 0.05,
                                fontWeight: FontWeight.bold,
                                color: color,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // 🔄 زر إعادة الاستبيان (بنفس عرض زر العودة)
                SizedBox(
                  width: buttonWidth,
                  height: screenHeight * 0.07,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade300,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => UserSelectionScreen()),
                      );
                    },
                    child: Text("إعادة الاستبيان", style: TextStyle(fontSize: screenWidth * 0.045)),
                  ),
                ),

                const SizedBox(height: 15),

                // ❌ زر العودة (بنفس عرض زر إعادة الاستبيان)
                SizedBox(
                  width: buttonWidth,
                  height: screenHeight * 0.07,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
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
                    child: Text(
                      "العودة",
                      style: TextStyle(fontSize: screenWidth * 0.045, color: Colors.redAccent),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }
}
