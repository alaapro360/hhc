import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'heart_2.dart'; // واجهة استبيان اعتلال عضلة القلب
import 'heart_3.dart'; // واجهة استبيان اضطرابات النظم
import 'heart_4.dart'; // واجهة استبيان أمراض الصمامات
import 'heart_5.dart';
import 'herat_attack/question_provider.dart';
import 'herat_attack/user_selection_screen.dart'; // واجهة استبيان التهاب القلب

void navigateToSymptomsScreen(BuildContext context, String selectedDisease) {
  if (selectedDisease == "النوبة القلبية") {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChangeNotifierProvider(
          create: (_) => QuestionProvider(), // ✅ تمرير `QuestionProvider`
          child: UserSelectionScreen(),
        ),
      ),
    );
  } else {
    final Map<String, Widget> diseaseScreens = {
      "اعتلال عضلة القلب": Heart2Screen(),
      "اضطرابات النظم": Heart3Screen(),
      "أمراض الصمامات": Heart4Screen(),
      "التهاب القلب": Heart5Screen(),
    };

    if (diseaseScreens.containsKey(selectedDisease)) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => diseaseScreens[selectedDisease]!),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ لم يتم العثور على الفحص لهذا المرض")),
      );
    }
  }
}

