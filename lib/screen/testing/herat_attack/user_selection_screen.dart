import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'question_screen.dart';
import 'question_provider.dart';

class UserSelectionScreen extends StatefulWidget {
  @override
  _UserSelectionScreenState createState() => _UserSelectionScreenState();
}

class _UserSelectionScreenState extends State<UserSelectionScreen> {
  String? selectedGender;
  bool isDiabetic = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          "اختيار البيانات الشخصية",
          style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildGenderSelection(),
              const SizedBox(height: 20),
              _buildDiabetesSwitch(),
              const SizedBox(height: 30),
              _buildContinueButton(context),
            ],
          ),
        ),
      ),
    );
  }

  /// 🟢 اختيار الجنس بتصميم حديث ومتقارب
  Widget _buildGenderSelection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            const Text("اختر الجنس", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ToggleButtons(
              isSelected: [selectedGender == "ذكر", selectedGender == "أنثى"],
              onPressed: (index) {
                setState(() {
                  selectedGender = index == 0 ? "ذكر" : "أنثى";
                });
              },
              borderRadius: BorderRadius.circular(10),
              borderColor: Colors.grey,
              selectedBorderColor: Colors.red.shade300,
              fillColor: Colors.red.shade200.withOpacity(0.2),
              children: [
                _buildGenderOption(Icons.person, "ذكر"),
                _buildGenderOption(Icons.person_2, "أنثى"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// أيقونة الجنس في زر التبديل
  Widget _buildGenderOption(IconData icon, String label) {
    Color iconColor = label == "ذكر" ? Colors.blueGrey : Colors.red.shade300; // تحديد اللون حسب الجنس

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        children: [
          Icon(icon, size: 40, color: iconColor), // لون الأيقونة حسب الجنس
          const SizedBox(height: 5),
          Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }


  /// 🟢 التبديل بين الإصابة بالسكري (RTL)
  Widget _buildDiabetesSwitch() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Directionality(
        textDirection: TextDirection.rtl, // جعل النص والعناصر من اليمين إلى اليسار
        child: ListTile(
          title: const Text(
            "هل أنت مصاب بالسكري؟",
            style: TextStyle(fontSize: 18),
            textAlign: TextAlign.right, // محاذاة النص لليمين
          ),
          trailing: Switch(
            value: isDiabetic,
            activeColor: Colors.red[300],
            onChanged: (value) => setState(() => isDiabetic = value),
          ),
        ),
      ),
    );
  }


  /// 🟢 زر المتابعة بتصميم متجاوب
  Widget _buildContinueButton(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double buttonWidth = constraints.maxWidth * 0.8;
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: selectedGender != null
              ? ElevatedButton(
            onPressed: () {
              Provider.of<QuestionProvider>(context, listen: false)
                  .setUserPreferences(selectedGender!, isDiabetic);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChangeNotifierProvider.value(
                    value: Provider.of<QuestionProvider>(context, listen: false),
                    child: QuestionScreen(),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red[300],
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(vertical: 15),
              minimumSize: Size(buttonWidth, 50),
            ),
            child: const Text("متابعة", style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold)),
          )
              : OutlinedButton(
            onPressed: null,
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(vertical: 15),
              minimumSize: Size(buttonWidth, 50),
            ),
            child: const Text("اختر الجنس للمتابعة", style: TextStyle(fontSize: 16, color: Colors.grey)),
          ),
        );
      },
    );
  }
}
