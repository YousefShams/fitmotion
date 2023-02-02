import 'package:flutter/material.dart';

import '../../../shared/styles/AppStyles.dart';

class ExerciseLineLandmark extends StatelessWidget {
  final double x1 , x2 , y1 , y2;
  final double width, height;
  final Color color;
  const ExerciseLineLandmark({this.color = Colors.cyanAccent, required this.width, required this.height,required this.x1, required this.x2, required this.y1, required this.y2, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: CustomPaint(
          painter: Line(
            landmark1: Offset( (1.0-x1) * width, y1 * height ),
            landmark2: Offset( (1.0-x2) * width, y2 * height ),
            color: color
          )
      ),
    );
  }
}


class Line extends CustomPainter {
  final Offset landmark1;
  final Offset landmark2;
  final Color color;
  Line({required this.color,required this.landmark1, required this.landmark2});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color
      ..strokeWidth = AppStyles.landmarkLineWidth;

    canvas.drawLine(landmark1, landmark2, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}