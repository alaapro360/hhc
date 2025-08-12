// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:heart_bpm/heart_bpm.dart';
// import 'ECG.dart';
// import 'resultPage.dart';
// import 'choose.dart'; // استيراد الواجهة الجديدة
// import 'package:audioplayers/audioplayers.dart';
//
// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//
//   @override
//   _HomePageState createState() => _HomePageState();
// }
//
// class _HomePageState extends State<HomePage> {
//   List<SensorValue> bpmValues = [];
//   bool isBPMEnabled = false;
//   Timer? timer;
//   DateTime? startTime;
//   double? averageBPM;
//   int remainingTime = 60;
//   AudioPlayer audioPlayer = AudioPlayer(); // مشغل الصوت
//
//
//   /// **بدء القياس**
//   Future<void> _startMeasurement() async {
//     setState(() {
//       isBPMEnabled = true;
//       startTime = DateTime.now();
//       bpmValues.clear();
//       averageBPM = null;
//       remainingTime = 60;
//     });
//
//     await audioPlayer.play(AssetSource('steadyheartratemonitorloop1min-6274.mp3')); // تأكد من وضع المقطع الصوتي في مجلد assets
//
//     timer = Timer.periodic(Duration(seconds: 1), (Timer t) {
//       if (remainingTime > 0) {
//         setState(() {
//           remainingTime--;
//         });
//       } else {
//         _stopMeasurement();
//         t.cancel();
//       }
//     });
//   }
//
//   /// **إيقاف القياس وحساب النتيجة**
//   Future<void> _stopMeasurement() async {
//     if (!isBPMEnabled) return;
//
//     setState(() {
//       isBPMEnabled = false;
//       timer?.cancel();
//       if (bpmValues.isNotEmpty) {
//         averageBPM = bpmValues.map((e) => e.value).reduce((a, b) => a + b) /
//             bpmValues.length;
//       }
//     });
//     _navigateToChoosePage();
//     await audioPlayer.stop();
//   }
//
//   /// **الانتقال إلى صفحة اختيار الحالة والعمر والجنس**
//   void _navigateToChoosePage() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => ChoosePage(
//           onSelected: (state, gender, age) {
//             _navigateToResults(state, gender, age);
//           },
//         ),
//       ),
//     );
//   }
//
//   /// **الانتقال إلى صفحة النتيجة مع تقييم الحالة**
//   void _navigateToResults(String state, String gender, int age) {
//     final duration = DateTime.now().difference(startTime!);
//     String statusMessage = _evaluateHeartRate(averageBPM!, state, gender, age);
//
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => ResultsPage(
//           state: state,
//           averageBPM: averageBPM!,
//           duration: duration,
//           statusMessage: statusMessage,
//         ),
//       ),
//     );
//   }
//
//
//   /// **تقييم معدل ضربات القلب بناءً على الحالة والعمر والجنس**
//   String _evaluateHeartRate(double bpm, String state, String gender, int age) {
//     int minBPM, maxBPM;
//
//     if (age < 18) {
//       minBPM = 70;
//       maxBPM = 100;
//     } else if (age >= 18 && age <= 60) {
//       minBPM = gender == 'ذكر' ? 60 : 65;
//       maxBPM = gender == 'ذكر' ? 100 : 105;
//     } else {
//       minBPM = 60;
//       maxBPM = 100;
//     }
//
//     if (state == 'راحة') {
//       if (bpm < minBPM) return 'نبضك منخفض جدًا، راجع الطبيب';
//       if (bpm >= minBPM && bpm <= maxBPM) return 'نبضك طبيعي';
//       return 'نبضك مرتفع قليلاً، حاول الاسترخاء';
//     } else if (state == 'نشاط خفيف') {
//       if (bpm < minBPM + 20)
//         return 'نبضك منخفض أثناء النشاط، تأكد من اختيار الحالة الصحيحة';
//       if (bpm >= minBPM + 20 && bpm <= maxBPM + 30) return 'نبضك طبيعي';
//       return 'نبضك مرتفع قليلاً، استرح إن شعرت بالتعب';
//     } else if (state == 'تعب') {
//       if (bpm < minBPM + 40)
//         return 'نبضك منخفض رغم التعب، تأكد من اختيار الحالة الصحيحة';
//       if (bpm >= minBPM + 40 && bpm <= maxBPM + 50) return 'نبضك طبيعي';
//       return 'نبضك مرتفع جدًا، استرح فورًا واستشر الطبيب إن استمر';
//     }
//     return 'غير معروف';
//   }
//
//   /// **حفظ النتيجة**
//   void _saveResult(String state, double bpm, Duration duration) {
//     print("تم حفظ النتيجة: الحالة: $state، BPM: $bpm، المدة: ${duration
//         .inSeconds} ثانية");
//   }
//
//   @override
//   void dispose() {
//     timer?.cancel();
//     audioPlayer.dispose(); // التخلص من مشغل الصوت
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: Text(
//           'معدل نبضات القلب',
//           style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
//         ),
//         iconTheme: IconThemeData(color: Colors.black),
//       ),
//       body: Stack(
//         children: [
//           SafeArea(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 if (isBPMEnabled)
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: MediaQuery
//                         .of(context)
//                         .size
//                         .width * 0.1),
//                     child: Column(
//                       children: [
//                         Text(
//                           '"ضع إصبعك برفق على الكاميرا ولا تحركها أثناء القياس"',
//                           style: TextStyle(fontSize: 18,
//                               color: Colors.grey),
//                           textAlign: TextAlign.center,
//                         ),
//                       ],
//                     ),
//                   ),
//                 if (!isBPMEnabled && averageBPM != null)
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.1),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Icon(Icons.favorite, color: Colors.pink, size: 28), // أيقونة القلب
//                         SizedBox(width: 5),
//                         Text(
//                           averageBPM!.toStringAsFixed(0), // عرض معدل نبضات القلب
//                           style: TextStyle(
//                             fontSize: 36,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black,
//                           ),
//                         ),
//                         SizedBox(width: 5),
//                         Text(
//                           "BPM",
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black,
//                           ),
//                         ),
//                         SizedBox(width: 8), // مسافة صغيرة بين النص والأيقونة
//                         Text(
//                           "آخر قياس",
//                           style: TextStyle(
//                             fontSize: 22,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//
//                 if (isBPMEnabled)
//                   HeartBPMDialog(
//                     context: context,
//                     showTextValues: false,
//                     borderRadius: 10,
//                     onRawData: (value) {},
//                     onBPM: (value) =>
//                         setState(() {
//                           if (bpmValues.length >= 100) bpmValues.removeAt(0);
//                           bpmValues.add(SensorValue(value: value.toDouble(),
//                               time: DateTime.now()));
//                         }),
//                   ),
//
//                 SizedBox(height: 20),
//                 Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       // عرض الصورة فقط عند ظهور زر "ابدأ القياس"
//                       if (!isBPMEnabled) // إذا كان الزر يعرض "ابدأ القياس"
//                         Column(
//                           children: [
//                             Image.asset(
//                               'assets/equalizer.png', // مسار الصورة
//                               width: 100, // عرض الصورة
//                               height: 100, // ارتفاع الصورة
//                             ),
//                             SizedBox(height: 40), // مسافة بين الصورة والزر
//                           ],
//                         ),
//                       Container(
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [Colors.pinkAccent, Colors.redAccent],
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                           ),
//                           borderRadius: BorderRadius.circular(30),
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.pinkAccent.withOpacity(0.3),
//                               blurRadius: 10,
//                               offset: Offset(0, 5),
//                             ),
//                           ],
//                         ),
//                         child: ElevatedButton.icon(
//                           icon: Icon(Icons.fingerprint_sharp, color: Colors.white, size: 40),
//                           label: Text(
//                             isBPMEnabled ? "إيقاف القياس" : "ابدأ القياس",
//                             style: TextStyle(color: Colors.white, fontSize: 30),
//                           ),
//                           onPressed: () {
//                             if (isBPMEnabled) {
//                               _stopMeasurement();
//                             } else {
//                               _startMeasurement();
//                             }
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.transparent,
//                             foregroundColor: Colors.white,
//                             padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(30),
//                             ),
//                             elevation: 0,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 if (isBPMEnabled)
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: MediaQuery
//                         .of(context)
//                         .size
//                         .width * 0.1),
//                     child: Column(
//                       children: [
//                         SizedBox(height: 20),
//                         Text(
//                           '..يتم القياس الآن',
//                           style: TextStyle(
//                             fontSize: 18,
//                             color: Colors.red.shade300,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         SizedBox(height: 10),
//                         Stack(
//                           alignment: Alignment.center,
//                           children: [
//                             // الحلقة الدائرية
//                             SizedBox(
//                               width: 100,
//                               height: 100,
//                               child: CircularProgressIndicator(
//                                 value: remainingTime / 60,
//                                 strokeWidth: 8,
//                                 backgroundColor: Colors.grey.shade300,
//                                 valueColor: AlwaysStoppedAnimation<Color>(
//                                     Colors.red.shade300),
//                               ),
//                             ),
//                             // الوقت المتبقي
//                             Text(
//                               '$remainingTime',
//                               style: TextStyle(
//                                 fontSize: 24,
//                                 fontWeight: FontWeight.bold,
//                                 color: Colors.red.shade300,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//               ],
//             ),
//           ),
//
//           // عرض واجهة ECGDisplay داخل مستطيل أعلى صفحة القياس
//           if (isBPMEnabled)
//             Positioned(
//               top: 20, // المسافة من الأعلى
//               left: 0, // يبدأ من أقصى اليسار
//               right: 0, // يمتد حتى أقصى اليمين
//               child: IgnorePointer(
//                 child: ECGDisplay(),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }