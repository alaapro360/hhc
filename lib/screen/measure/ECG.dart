import 'dart:math';
import 'package:flutter/material.dart';

class ECGDisplay extends StatefulWidget {
  const ECGDisplay({super.key});

  @override
  _ECGDisplayState createState() => _ECGDisplayState();
}

class _ECGDisplayState extends State<ECGDisplay> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final List<double> _ecgData = List.generate(100, (index) => 0.0); // بيانات وهمية لتخطيط القلب

  @override
  void initState() {
    super.initState();

    // تحريك الخط باستخدام AnimationController
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15), // زيادة المدة إلى 15 ثانية لجعل الحركة أبطأ
    )..repeat();

    _animation = Tween(begin: 0.0, end: 1.0).animate(_controller)
      ..addListener(() {
        setState(() {
          // تحديث بيانات تخطيط القلب (وهمية)
          _ecgData.removeAt(0);
          _ecgData.add(_generateECGValue(_controller.value));
        });
      });
  }

  double _generateECGValue(double time) {
    // دالة تحاكي تخطيط القلب الحقيقي مع قمم حادة ومتقاربة
    final double pWave = sin(time * 2 * pi) * 10; // موجة P
    final double qrsComplex = _sharpPeak(time * 40 * pi) * 50; // زيادة التردد لجعل القمم متقاربة
    final double tWave = sin(time * 1.5 * pi) * 15; // موجة T

    return pWave + qrsComplex + tWave; // جمع الموجات
  }

  double _sharpPeak(double x) {
    // دالة لإنشاء قمم أكثر حدة باستخدام دالة القيمة المطلقة والقوة
    return sin(x) * pow(sin(x), 6).abs(); // زيادة القوة لجعل القمم أكثر حدة
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width, // نفس عرض الواجهة
      height: 150, // ارتفاع المستطيل
      decoration: BoxDecoration(
        border: Border.all(color: Colors.red.withOpacity(0.5), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: CustomPaint(
          size: Size(MediaQuery.of(context).size.width, 150),
          painter: _ECGPainter(_ecgData),
        ),
      ),
    );
  }
}

class _ECGPainter extends CustomPainter {
  final List<double> ecgData;

  _ECGPainter(this.ecgData);

  @override
  void paint(Canvas canvas, Size size) {
    // رسم الخلفية الشبكية
    final gridPaint = Paint()
      ..color = Colors.red.withOpacity(0.2)
      ..strokeWidth = 1;

    const gridStep = 20.0;
    for (double x = 0; x < size.width; x += gridStep) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += gridStep) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    // رسم الخط المتحرك (تخطيط القلب)
    final ecgPaint = Paint()
      ..color = Colors.red
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final path = Path();
    final xStep = size.width / (ecgData.length - 1);

    for (int i = 0; i < ecgData.length; i++) {
      final x = i * xStep;
      final y = size.height / 2 - ecgData[i];
     // final y = size.height / 2 - ecgData[i] * 0.5; // ضبط الارتفاع ليكون في المنتصف


      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, ecgPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
