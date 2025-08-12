import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

Future<void> exportFirestoreToJson() async {
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  // استبدل "your_collection" باسم المجموعة التي تريد تصديرها
  QuerySnapshot snapshot = await firestore.collection('users').get();

  // تحويل البيانات إلى قائمة من الخرائط (maps)
  List<Map<String, dynamic>> data = snapshot.docs.map((doc) => doc.data() as Map<String, dynamic>).toList();

  // تحويل البيانات إلى JSON
  String jsonString = jsonEncode(data);

  // الحصول على المسار لحفظ الملف
  Directory dir = await getApplicationDocumentsDirectory();
  File file = File('${dir.path}/firestore_data.json');

  // حفظ البيانات في ملف
  await file.writeAsString(jsonString);

  // طباعة المسار حيث تم تخزين الملف
  print("🔥 تم تصدير البيانات إلى: ${file.path}");
}
