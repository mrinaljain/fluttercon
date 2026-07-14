import 'package:flutter/material.dart';

class MyCanvas extends StatelessWidget {
  const MyCanvas({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: MyPainter(),
      size: Size(double.infinity, double.infinity),
    );
  }
}

class MyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    paint.color = Colors.red;
    paint.strokeWidth = 2;
    paint.style = PaintingStyle.stroke;

    // TODO: implement paint
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), 80, paint);
    canvas.drawLine(Offset(10, 10), Offset(size.width - 10, 10), paint);

    canvas.drawRect(
      Rect.fromLTWH(100, 100, 100, 100),
      paint,
    );


// Rectangle
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(size.width/2, size.height/2),
        width: 100,
        height: 100,
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
