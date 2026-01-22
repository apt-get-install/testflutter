import 'package:flutter/material.dart';

class CharacterWidget extends StatelessWidget {
  final double scale;
  final Color color;

  const CharacterWidget({
    super.key,
    this.scale = 1.0,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: SizedBox(
        width: 40,
        height: 80,
        child: CustomPaint(
          painter: StickFigurePainter(color: color),
        ),
      ),
    );
  }
}

class StickFigurePainter extends CustomPainter {
  final Color color;

  StickFigurePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    double centerX = size.width / 2;

    // Head
    canvas.drawCircle(Offset(centerX, 10), 6, paint..style = PaintingStyle.fill);

    // Body
    canvas.drawLine(Offset(centerX, 16), Offset(centerX, 50), paint);

    // Arms
    canvas.drawLine(Offset(centerX, 25), Offset(centerX - 15, 40), paint);
    canvas.drawLine(Offset(centerX, 25), Offset(centerX + 15, 40), paint);

    // Legs
    canvas.drawLine(Offset(centerX, 50), Offset(centerX - 15, 75), paint);
    canvas.drawLine(Offset(centerX, 50), Offset(centerX + 15, 75), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
