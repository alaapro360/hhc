import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../records.dart';
import 'home1.dart';

class ResultsPage extends StatelessWidget {
  final String state;
  final double averageBPM;
  final Duration duration;
  final String statusMessage;

  const ResultsPage({
    super.key,
    required this.state,
    required this.averageBPM,
    required this.duration,
    required this.statusMessage,
  });

  /// **دالة لحفظ النتيجة في Firestore داخل collection `resultmeasurement`**
  Future<void> _saveResult(BuildContext context) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print("⚠️ لا يوجد مستخدم مسجل الدخول!");
        return;
      }

      DocumentReference userDocRef =
      FirebaseFirestore.instance.collection('users').doc(user.uid);

      await userDocRef.collection('resultmeasurement').add({
        'state': state,
        'averageBPM': averageBPM,
        'durationInSeconds': duration.inSeconds,
        'statusMessage': statusMessage,
        'timestamp': FieldValue.serverTimestamp(),
      });

      print("✅ تم حفظ النتيجة بنجاح في Firestore!");

      // الانتقال إلى records.dart بعد الحفظ
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => HistoryPage()));
    } catch (e) {
      print("❌ خطأ أثناء الحفظ: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text(
            'نتيجة القياس',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'تفاصيل القياس',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.red.shade300,
                        ),
                      ),
                      SizedBox(height: 10),
                      _buildResultItem('حالتك', state),
                      _buildResultItem('متوسط معدل ضربات القلب',
                          '${averageBPM.toStringAsFixed(1)} BPM'),
                      _buildResultItem('مدة القياس', '${duration.inSeconds} ثانية'),
                      SizedBox(height: 10),
                      Text(
                        'التقييم: $statusMessage',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: statusMessage == 'نبضك طبيعي'
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    icon: Icon(Icons.save, color: Colors.white),
                    label: Text(
                      'حفظ النتيجة',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade300,
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 5,
                    ),
                    onPressed: () async {
                      await _saveResult(context);
                    },
                  ),
                  ElevatedButton.icon(
                    icon: Icon(Icons.delete, color: Colors.white),
                    label: Text(
                      'عدم الحفظ',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey,
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 5,
                    ),
                    onPressed: () {
                      // الانتقال إلى home1.dart عند عدم الحفظ
                      Navigator.pushReplacement(
                          context, MaterialPageRoute(builder: (context) => HomePage()));
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade700,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              color: Colors.blueGrey,
            ),
          ),
        ],
      ),
    );
  }
}
