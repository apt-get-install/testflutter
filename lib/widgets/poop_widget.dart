import 'package:flutter/material.dart';

class PoopWidget extends StatelessWidget {
  final double size;

  const PoopWidget({super.key, this.size = 30});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: PoopPainter(),
      ),
    );
  }
}

class PoopPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF8B4513)
      ..style = PaintingStyle.fill;

    final path = Path();

    // Simple poop shape (triangular blob)
    path.moveTo(size.width / 2, 0);
    path.quadraticBezierTo(size.width, size.height * 0.8, size.width * 0.8, size.height);
    path.lineTo(size.width * 0.2, size.height);
    path.quadraticBezierTo(0, size.height * 0.8, size.width / 2, 0);

    canvas.drawPath(path, paint);

    // Add some detail
    final detailPaint = Paint()
      ..color = Colors.black.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawPath(path, detailPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
