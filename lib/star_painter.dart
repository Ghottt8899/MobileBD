import 'package:flutter/material.dart';
import 'dart:math';

class StarPainter extends CustomPainter {
  final Color color;

  StarPainter({this.color = Colors.amber});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path();

    double w = size.width;
    double h = size.height;
    double cx = w / 2;
    double cy = h / 2;
    double radius = w / 2;

    for (int i = 0; i < 5; i++) {
      double outerAngle = (pi / 2) + (2 * pi * i / 5);
      double innerAngle = outerAngle + pi / 5;

      double x1 = cx + radius * cos(outerAngle);
      double y1 = cy - radius * sin(outerAngle);

      double x2 = cx + (radius / 2) * cos(innerAngle);
      double y2 = cy - (radius / 2) * sin(innerAngle);

      if (i == 0) path.moveTo(x1, y1);
      path.lineTo(x1, y1);
      path.lineTo(x2, y2);
    }

    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
