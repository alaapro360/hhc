import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart'; // مشاركة النتيجة

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    User? user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: Text('السجل')),
        body: Center(
          child: Text('الرجاء تسجيل الدخول لرؤية سجل القياسات'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'السجلات',
          style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('resultmeasurement')
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text('لا توجد نتائج محفوظة.'));
          }

          List<DocumentSnapshot> measurements = snapshot.data!.docs;

          return ListView.builder(
            itemCount: measurements.length,
            itemBuilder: (context, index) {
              var data = measurements[index].data() as Map<String, dynamic>;
              String docId = measurements[index].id; // ID للوثيقة
              String state = data['state'] ?? 'غير معروف';
              double bpm = (data['averageBPM'] ?? 0).toDouble();
              int duration = data['durationInSeconds'] ?? 0;
              String statusMessage = data['statusMessage'] ?? 'غير متوفر';
              Timestamp? timestamp = data['timestamp'];

              String formattedDate = timestamp != null
                  ? DateFormat('MMM d, yyyy HH:mm').format(timestamp.toDate())
                  : "تاريخ غير متاح";

              return GestureDetector(
                onTap: () {
                  _showOptionsBottomSheet(context, user.uid, docId, state, bpm, duration, statusMessage, formattedDate);
                },
                child: _buildHistoryCard(state, bpm, duration, statusMessage, formattedDate),
              );
            },
          );
        },
      ),
    );
  }

  /// **🔹 نافذة الخيارات عند النقر على النتيجة**
  void _showOptionsBottomSheet(BuildContext context, String userId, String docId,
      String state, double bpm, int duration, String statusMessage, String date) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.share, color: Colors.blueGrey),
                title: Text('مشاركة النتيجة'),
                onTap: () {
                  Navigator.pop(context);
                  _shareResult(context, state, bpm, duration, statusMessage, date);
                },
              ),
              ListTile(
                leading: Icon(Icons.delete, color: Colors.pinkAccent),
                title: Text('حذف النتيجة'),
                onTap: () {
                  Navigator.pop(context);
                  _deleteResult(context, userId, docId);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  /// **🗑️ دالة حذف النتيجة من Firestore**
  void _deleteResult(BuildContext context, String userId, String docId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('حذف النتيجة'),
        content: Text('هل أنت متأكد أنك تريد حذف هذه النتيجة؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('إلغاء'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _confirmDelete(userId, docId, context);
            },
            child: Text('حذف', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(String userId, String docId, BuildContext context) {
    FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('resultmeasurement')
        .doc(docId)
        .delete()
        .then((_) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("تم حذف النتيجة بنجاح")));
    }).catchError((error) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("حدث خطأ أثناء الحذف")));
    });
  }

  /// **📤 دالة مشاركة النتيجة مع أي تطبيق آخر**
  Future<void> _shareResult(BuildContext context, String state, double bpm, int duration, String statusMessage, String date) async {
    String resultText = """
📌 **نتيجة قياس نبضات القلب**
---------------------------------
🕒 التاريخ: $date
📍 الحالة: $state
💓 معدل النبض: ${bpm.toStringAsFixed(1)} BPM
⏳ مدة القياس: $duration ثانية
🩺 التقييم: $statusMessage
---------------------------------
📲 تم إرسال هذه النتيجة من تطبيق مراقبة نبضات القلب ❤️
""";

    try {
      final box = context.findRenderObject() as RenderBox?;
      await Share.share(
        resultText,
        sharePositionOrigin: box!.localToGlobal(Offset.zero) & box.size,
      );
      print("✅ تمت مشاركة النتيجة بنجاح!");
    } catch (e) {
      print("❌ خطأ أثناء المشاركة: $e");
    }
  }

  /// **🎨 تصميم عنصر السجل**
  Widget _buildHistoryCard(String state, double bpm, int duration, String statusMessage, String date) {
    Color statusColor = _getStatusColor(state);

    return Card(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // الأيقونة ومعدل النبضات في اليسار
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.favorite, color: Colors.pink, size: 24),
                Text(
                  '$bpm',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  "bpm",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
            // النصوص في اليمين
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        state,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(Icons.circle, color: statusColor, size: 12),
                    ],
                  ),
                  SizedBox(height: 4),
                  Text(
                    statusMessage,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                  Text(
                    "مدة القياس: ${duration}s",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                  Text(
                    date,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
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

  /// **🟢 تحديد لون الحالة**
  Color _getStatusColor(String state) {
    switch (state) {
      case 'راحة':
        return Colors.green;
      case 'نشاط خفيف':
        return Colors.orange;
      case 'تعب':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}