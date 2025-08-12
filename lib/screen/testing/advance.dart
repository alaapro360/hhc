import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MaterialApp(
    home: UserInputForm(),
    locale: Locale('ar'), // جعل التطبيق يدعم اللغة العربية
    supportedLocales: [Locale('ar')],
    debugShowCheckedModeBanner: false,
  ));
}

class UserInputForm extends StatefulWidget {
  const UserInputForm({super.key});

  @override
  _UserInputFormState createState() => _UserInputFormState();
}

class _UserInputFormState extends State<UserInputForm> {
  final _formKey = GlobalKey<FormState>();
  String predictionResult = "لم يتم إرسال البيانات بعد";

  final Map<String, dynamic> formData = {
    "age": "",
    "sex": null,
    "cp": null,
    "trestbps": "",
    "chol": "",
    "fbs": null,
    "restecg": null,
    "thalach": "",
    "exang": null,
    "oldpeak": "",
    "slope": null,
    "ca": "",
    "thal": null,
  };

  final Map<int, String> sexOptions = {0: "أنثى", 1: "ذكر"};
  final Map<int, String> cpOptions = {
    0: "الذبحة الصدرية النموذجية",
    1: "الذبحة الصدرية غير النموذجية",
    2: "ألم غير مرتبط بالذبحة",
    3: "بدون ألم صدر",
  };
  final Map<int, String> fbsOptions = {
    0: "أقل من 120 mg/dl",
    1: "أكبر من أو يساوي 120 mg/dl"
  };
  final Map<int, String> restecgOptions = {
    0: "طبيعي",
    1: "تشوهات في الموجة ST-T",
    2: "تضخم البطين الأيسر"
  };
  final Map<int, String> exangOptions = {0: "لا يوجد ألم", 1: "يوجد ألم"};
  final Map<int, String> slopeOptions = {0: "هابط", 1: "مسطح", 2: "صاعد"};
  final Map<int, String> thalOptions = {
    0: "غير معروف",
    1: "طبيعي",
    2: "خلل ثابت",
    3: "خلل قابل للانعكاس"
  };

  Future<void> sendDataToModel() async {
    final String url = "http://192.168.8.120:5000/predict";

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(formData),
      );

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        final prediction = result['prediction'];

        setState(() {
          predictionResult = "نتيجة التنبؤ: ${prediction == 0 ? 'سلبي (سليم)' : 'إيجابي (مصاب)'}";
        });

        // عرض النافذة المنبثقة بناءً على نتيجة التنبؤ
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("نتيجة التنبؤ",
              textAlign: TextAlign.center,),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    prediction == 0
                        ? "assets/1350095.png" // صورة للنتيجة السلبية
                        : "assets/heart-man.webp", // صورة للنتيجة الإيجابية
                    width: 100,
                    height: 100,
                  ),
                  SizedBox(height: 10),
                  Text(prediction == 0 ? "النتيجة سليم (قلبك بصحة جيدة)" : "النتيجة مصاب "
                      "\n  عليك الاهتمام بصحة قلبك )"
                      "\n (ومتابعة طبيبك بشكل مستمر ",
                    textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text("حسناً",
                  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),),
                ),
              ],
            );
          },
        );
      } else {
        setState(() {
          predictionResult = "خطأ في التنبؤ، حاول مجددًا!";
        });
      }
    } catch (e) {
      setState(() {
        predictionResult = "تعذر الاتصال بالخادم: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white70,
        title: Text(
          "اختبار الإصابة بأمراض القلب",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              buildTextField("Age (العمر)", "age"),
              buildDropdownField("Sex (الجنس)", "sex", sexOptions),
              buildDropdownField(
                  "Chest Pain Type (نوع ألم الصدر)", "cp", cpOptions),
              buildTextField(
                  "Resting Blood Pressure (ضغط الدم أثناء الراحة)", "trestbps"),
              buildTextField("Cholesterol (مستوى الكوليسترول)", "chol"),
              buildDropdownField("Fasting Blood Sugar (سكر الدم أثناء الصيام)",
                  "fbs", fbsOptions),
              buildDropdownField(
                  "Rest ECG (نتائج تخطيط القلب)", "restecg", restecgOptions),
              buildTextField(
                  "Max Heart Rate (أقصى معدل لضربات القلب)", "thalach"),
              buildDropdownField(
                  "Exercise Induced Angina (الذبحة الناتجة عن التمارين)",
                  "exang",
                  exangOptions),
              buildTextField("Oldpeak", "oldpeak"),
              buildDropdownField(
                  "Slope (ميل المنحنى ST)", "slope", slopeOptions),
              buildTextField("CA (عدد أوعية الدم المسدودة)", "ca"),
              buildDropdownField(
                  "Thal (نتائج فحص الثلاسيميا)", "thal", thalOptions),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    sendDataToModel();
                  }
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.red, // تغيير لون الخط عند الضغط
                  backgroundColor: Colors.red.shade300, // لون أفتح قليلاً للبوتون
                ),
                child: Text(
                  "إرسال البيانات",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white),
                ),
              ),
              SizedBox(height: 20),
              Text(
                predictionResult,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField(String label, String key) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
        fontSize: 18), // جعل الخط أغمق
      ),
      keyboardType: TextInputType.number,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "مطلوب";
        }
        final int? age = int.tryParse(value);
        if (age == null || age < 15 || age > 120) {
          // return "يجب أن يكون العمر بين 15 و 120";
        }
        if (value.length > 3) {
          //return "العمر لا يمكن أن يتجاوز 3 أرقام";
        }
        return null;
      },
      onSaved: (value) => formData[key] = value ?? "",
    );
  }

  Widget buildDropdownField(
      String label, String key, Map<int, String> options) {
    return DropdownButtonFormField<int>(
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
        fontSize: 22), // جعل الخط أغمق
      ),
      value: formData[key] != null ? formData[key] : null,
      hint: Text(" "),
      onChanged: (value) => setState(() => formData[key] = value),
      items: options.entries
          .map((entry) => DropdownMenuItem<int>(
        value: entry.key,
        child: Text(entry.value,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16,color: Colors.black87,fontWeight: FontWeight.bold), // حجم الخط في القائمة المنسدلة
        ),
      ))
          .toList(),
    );
  }
}