import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class ChoosePage extends StatefulWidget {
  final Function(String state, String gender, int age) onSelected;

  const ChoosePage({super.key, required this.onSelected});

  @override
  _ChoosePageState createState() => _ChoosePageState();
}

class _ChoosePageState extends State<ChoosePage> {
  String? selectedGender;
  final TextEditingController _ageController = TextEditingController();
  bool passToggle = true;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          title: const Text(
            'اختيار الحالة والعمر والجنس',
            style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          iconTheme: const IconThemeData(color: Colors.black),
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
                  child: TextField(
                    controller: _ageController,
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: "العمر",
                      labelStyle: TextStyle(
                        fontSize: 20, // حجم النص
                        color: Colors.blueGrey, // لون النص
                        fontWeight: FontWeight.bold, // جعل النص أكثر وضوحًا
                      ),
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.calendar_today),
                      focusedBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.redAccent),
                      ),
                    ),
                    onTap: () async {
                      int? selectedAge = await showDialog<int>(
                        context: context,
                        builder: (BuildContext context) {
                          int tempAge = 10; // بداية العمر من 10 سنوات
                          return AlertDialog(
                            title: const Text("حدد العمر",
                                textAlign: TextAlign.center),
                            content: SizedBox(
                              height: 200,
                              child: CupertinoPicker(
                                itemExtent: 32.0,
                                onSelectedItemChanged: (int value) {
                                  tempAge = value + 10; // بداية العمر من 10 سنوات
                                },
                                children: List<Widget>.generate(
                                  91, // 100 - 10 + 1 = 91 عنصر
                                      (int index) => Center(
                                    child: Text("${index + 10}"), // بداية العمر من 10 سنوات
                                  ),
                                ),
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.pop(context, tempAge);
                                },
                                child: const Text("موافق",
                                    style: TextStyle(
                                      color: Colors.black,
                                    )),
                              ),
                            ],
                          );
                        },
                      );

                      if (selectedAge != null) {
                        setState(() {
                          _ageController.text = "$selectedAge";
                        });
                      }
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
                  child: GestureDetector(
                    onTap: () async {
                      String? gender = await showDialog<String>(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text("حدد الجنس",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                )),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ListTile(
                                  trailing: const Icon(Icons.person, color: Colors.blueGrey), // الأيقونة على اليمين
                                  title: const Text(
                                    "ذكر",
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.black,
                                    ),
                                    textAlign: TextAlign.right, // محاذاة النص لليمين
                                  ),
                                  onTap: () {
                                    Navigator.pop(context, "ذكر");
                                  },
                                ),
                                ListTile(
                                  trailing: const Icon(Icons.person_2, color: Colors.pinkAccent), // الأيقونة على اليمين
                                  title: const Text(
                                    "أنثى",
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: Colors.black,
                                    ),
                                    textAlign: TextAlign.right, // محاذاة النص لليمين
                                  ),
                                  onTap: () {
                                    Navigator.pop(context, "أنثى");
                                  },
                                ),
                              ],
                            ),
                          );
                        },
                      );

                      if (gender != null) {
                        setState(() {
                          selectedGender = gender;
                        });
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.red.shade300),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                selectedGender == "ذكر"
                                    ? Icons.person
                                    : selectedGender == "أنثى"
                                    ? Icons.person_2
                                    : Icons.person,
                                color: selectedGender == "ذكر"
                                    ? Colors.blueGrey
                                    : selectedGender == "أنثى"
                                    ? Colors.red.shade300
                                    : Colors.black54,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                selectedGender ?? "حدد الجنس",
                                style: const TextStyle(fontSize: 16, color: Colors.black54),
                              ),
                            ],
                          ),
                          const Icon(Icons.arrow_drop_down),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                _buildStateButton('راحة', Icons.self_improvement, Colors.grey),
                _buildStateButton('نشاط خفيف', Icons.directions_walk, Colors.red.shade200),
                _buildStateButton('تعب', Icons.directions_run_rounded, Colors.red.shade300),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStateButton(String state, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: ElevatedButton.icon(
        onPressed: () {
          if (selectedGender == null || _ageController.text.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('الرجاء اختيار الجنس والعمر')),
            );
            return;
          }
          widget.onSelected(state, selectedGender!, int.parse(_ageController.text));
        },
        icon: Icon(icon, color: Colors.white, size: 30),
        label: Text(state, style: const TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 5,
        ),
      ),
    );
  }
}