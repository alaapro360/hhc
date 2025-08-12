import 'package:flutter/material.dart';
import 'risk_result_screen.dart';

class Question {
  final String section;
  final String question;
  final List<String> options;
  String? selectedOption;

  Question(this.section, this.question, this.options);
}

class QuestionProvider with ChangeNotifier {
  final List<Question> allQuestions = [
    // ✅ الأسئلة العامة
    Question("عام", "ما مدى شدة الألم أو الضغط في صدرك؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("عام", "هل يمتد الألم إلى ذراعك اليسرى، فكك، رقبتك، ظهرك، أو معدتك؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("عام", "ما مدى شعورك بضيق التنفس حتى عندما تكون في وضع الراحة؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("عام", "ما مدى شدة التعرق البارد المفاجئ؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("عام", "ما مدى شدة الدوخة أو الشعور بالإغماء؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("عام", "ما مدى شدة الغثيان أو القيء؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("عام", "ما مدى شعورك بالإرهاق الشديد غير المبرر حتى بعد الراحة؟", ["لا", "خفيف", "متوسط", "شديد"]),

    // ✅ الأسئلة الخاصة بالنساء
    Question("للنساء", "هل تعانين من ألم غير تقليدي في الجزء العلوي من الظهر أو الفك؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("للنساء", "هل تشعرين بتعب شديد وغير مبرر حتى بدون بذل مجهود؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("للنساء", "ما مدى إحساسك بعسر الهضم أو حرقان المعدة المشابه للحموضة؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("للنساء", "هل تعانين من دوخة أو إغماء دون سبب واضح؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("للنساء", "هل لاحظت ضيقًا متزايدًا في التنفس خلال الأنشطة اليومية؟", ["لا", "خفيف", "متوسط", "شديد"]),

    // ✅ الأسئلة الخاصة بالرجال
    Question("للرجال", "هل شعرت بألم مفاجئ في الذراع أو الكتف دون إصابة واضحة؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("للرجال", "هل سبق أن استيقظت من النوم بسبب ألم شديد في صدرك أو كتفك؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("للرجال", "هل تعاني من زيادة مفاجئة في ضربات القلب أو خفقان قوي؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("للرجال", "هل شعرت بتعب شديد بعد مجهود بسيط؟", ["لا", "خفيف", "متوسط", "شديد"]),

    // ✅ الأسئلة الخاصة بمرضى السكري
    Question("مرضى السكري", "ما مدى شعورك بضيق التنفس دون الشعور بألم في الصدر؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("مرضى السكري", "هل لاحظت زيادة غير مبررة في التعرق البارد؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("مرضى السكري", "ما مدى شعورك بالإرهاق غير المبرر حتى مع الراحة؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("مرضى السكري", "هل تشعر بألم خفيف ولكنه مستمر في الصدر؟", ["لا", "خفيف", "متوسط", "شديد"]),
    Question("مرضى السكري", "هل تعاني من خفقان القلب بشكل متكرر؟", ["لا", "خفيف", "متوسط", "شديد"]),
  ];

  List<Question> filteredQuestions = [];
  int currentQuestionIndex = 0;
  int severeCount = 0;
  int mediumCount = 0;
  String? selectedGender;
  bool isDiabetic = false;

  void setUserPreferences(String gender, bool diabetic) {
    selectedGender = gender;
    isDiabetic = diabetic;

    filteredQuestions = allQuestions.where((q) {
      return q.section == "عام" ||
          (q.section == "للنساء" && gender == "أنثى") ||
          (q.section == "للرجال" && gender == "ذكر") ||
          (q.section == "مرضى السكري" && diabetic);
    }).toList();

    currentQuestionIndex = 0;
    severeCount = 0;
    mediumCount = 0;
    notifyListeners();
  }

  void answerQuestion(String answer, BuildContext context) {
    filteredQuestions[currentQuestionIndex].selectedOption = answer;
    if (answer == "شديد") severeCount++;
    if (answer == "متوسط") mediumCount++;

    if (currentQuestionIndex < filteredQuestions.length - 1) {
      currentQuestionIndex++;
      notifyListeners();
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => RiskResultScreen(),
        ),
      );
    }
  }

  int calculateRiskLevel() {
    if (severeCount >= 2 || (severeCount >= 1 && mediumCount >= 2)) return 3;
    if (mediumCount >= 3) return 2;
    return 1;
  }
}
