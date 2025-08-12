import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'risk_result_screen.dart';
import 'question_provider.dart';

class QuestionScreen extends StatelessWidget {
  const QuestionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(" النوبة القلبية",
          style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Consumer<QuestionProvider>(
        builder: (context, provider, _) {
          if (provider.filteredQuestions.isEmpty) {
            return const Center(
              child: Text(
                "❌ لا توجد أسئلة متاحة، الرجاء التحقق من اختيارك.",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            );
          }

          Question currentQuestion = provider.filteredQuestions[provider.currentQuestionIndex];

          return LayoutBuilder(
            builder: (context, constraints) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// 🟠 **رقم السؤال**
                    Text(
                      "السؤال ${provider.currentQuestionIndex + 1} من ${provider.filteredQuestions.length}",
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 40),

                    /// 🟡 **بطاقة السؤال**
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          currentQuestion.question,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    const SizedBox(height: 80),

                    /// 🟢 **أزرار الإجابات**
                    Expanded(
                      child: ListView.builder(
                        itemCount: currentQuestion.options.length,
                        itemBuilder: (context, index) {
                          String option = currentQuestion.options[index];
                          Color buttonColor = _getOptionColor(index); // 🎨 تغيير لون كل خيار

                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: buttonColor, // لون الزر
                                foregroundColor: Colors.white, // لون النص
                                padding: const EdgeInsets.symmetric(vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              onPressed: () {
                                provider.answerQuestion(option, context);
                                if (provider.currentQuestionIndex >= provider.filteredQuestions.length - 1) {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ChangeNotifierProvider.value(
                                        value: provider,
                                        child: RiskResultScreen(),
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: Text(option, textAlign: TextAlign.center, style: const TextStyle(fontSize: 25,fontWeight: FontWeight.bold)),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  /// 🎨 **دالة إرجاع ألوان الإجابات بشكل مختلف لكل زر**
  Color _getOptionColor(int index) {
    List<Color> colors = [Colors.grey, Colors.red.shade100, Colors.red.shade200, Colors.red.shade300, Colors.red];
    return colors[index % colors.length]; // اختيار لون بشكل دوري
  }
}