import 'package:flutter/material.dart';
import 'package:hhc/screen/testing/symptoms.dart';
import 'testing/advance.dart';

class DiagnosisSelectionScreen extends StatelessWidget {
  final String diseaseName; // ✅ تعريف المرض كمُتغير داخل الكلاس

  const DiagnosisSelectionScreen({super.key, required this.diseaseName}); // ✅ استقبال المرض عند التنقل إليه

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "اختر طريقة الفحص",
          style: TextStyle(fontFamily: 'Cairo', fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "كيف تريد إجراء الفحص؟",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // زر التشخيص عن طريق الأعراض
            GestureDetector(
              onTap: () {
                navigateToSymptomsScreen(context, diseaseName); // ✅ انتقال حسب المرض المختار
              },
              child: Column(
                children: [
                  Image.asset(
                    'assets/heart-attack.png', // مسار الصورة
                    height: 120,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "عن طريق الأعراض",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // زر التشخيص عن طريق التحاليل
            GestureDetector(
              onTap: () {
                _showManualEntryDialog(context);
              },
              child: Column(
                children: [
                  Image.asset(
                    'assets/biomedical.png', // مسار الصورة
                    height: 120,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "عن طريق التحاليل",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Cairo',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // نافذة إدخال القيم يدويًا
  void _showManualEntryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text(
            'إدخال يدوي للقيم (بيانات التقرير)',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Cairo',
            ),
          ),
          content: const Text(
            'إذا كان لديك قيم من طبيب أو مختبر، يمكنك إدخالها يدويًا في الشاشة التالية',
            style: TextStyle(fontSize: 16, fontFamily: 'Cairo'),
            textAlign: TextAlign.center,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('إلغاء',
              style: TextStyle(color: Colors.redAccent,
                  fontWeight: FontWeight.bold,fontSize: 16),),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => UserInputForm()),
                );
              },
              child: const Text('موافق',
                style: TextStyle(color: Colors.blueGrey,
                fontWeight: FontWeight.bold,fontSize: 16),),
            ),
          ],
        );
      },
    );
  }
}
