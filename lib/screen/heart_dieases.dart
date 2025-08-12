import 'package:flutter/material.dart';
import 'package:hhc/screen/test.dart';

class HeartDiseasesScreen extends StatelessWidget {
  const HeartDiseasesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // التأكيد على أن الخلفية بيضاء
      appBar: AppBar(
        title: const Text(
          'أمراض القلب',
          style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0, // إزالة الظل أسفل الـ AppBar
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20.0), // إضافة مسافة بين AppBar والمحتوى
        child: ListView(
          padding: const EdgeInsets.all(20.0),
          children: [
            _buildDiseaseButton(context, 'النوبة القلبية', Colors.red[300]!),
            const SizedBox(height: 20),
            _buildDiseaseButton(context, 'اعتلال عضلة القلب', Colors.red[300]!),
            const SizedBox(height: 20),
            _buildDiseaseButton(context, 'اضطرابات النظم', Colors.red[300]!),
            const SizedBox(height: 20),
            _buildDiseaseButton(context, 'أمراض الصمامات', Colors.red[300]!),
            const SizedBox(height: 20),
            _buildDiseaseButton(context, 'التهاب القلب', Colors.red[300]!),
          ],
        ),
      ),
    );
  }

  Widget _buildDiseaseButton(BuildContext context, String diseaseName, Color color) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DiagnosisSelectionScreen(diseaseName: diseaseName)),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 35, horizontal: 30),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Center(
          child: Text(
            diseaseName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
