import 'package:flutter/material.dart';

class EngageScreen extends StatelessWidget {
  const EngageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF4CAF50),
        elevation: 0,
        centerTitle: true,
        leading: const Padding(
          padding: EdgeInsets.only(left: 16),
          child: Icon(Icons.menu, color: Colors.white),
        ),
        title: const Text(
          'Engage',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.search, color: Colors.white, size: 26),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Engage logo
              Container(
                width: 160,
                height: 140,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: CustomPaint(painter: _EngageLogoPainter()),
              ),
              const SizedBox(height: 32),
              const Text(
                'Welcome to telebirr Engage',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 60),
              Text(
                'Engage with your friends\nand family and experience\nthe power of telebirr!!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 80),
              SizedBox(
                width: 200,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: const Text(
                    'Start Engaging',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EngageLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    // Blue circle outline
    final bluePaint = Paint()
      ..color = const Color(0xFF1A7DC4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    canvas.drawCircle(Offset(cx, cy - 8), size.width * 0.38, bluePaint);

    // Yellow speech bubble (left)
    final yellowPaint = Paint()..color = const Color(0xFFFFAA00);
    final yellowBubble = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(cx - 18, cy - 10), width: 60, height: 44),
      const Radius.circular(22),
    );
    canvas.drawRRect(yellowBubble, yellowPaint);

    // Blue speech bubble (right)
    final blueFillPaint = Paint()..color = const Color(0xFF1A7DC4);
    final blueBubble = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(cx + 18, cy - 10), width: 60, height: 44),
      const Radius.circular(22),
    );
    canvas.drawRRect(blueBubble, blueFillPaint);

    // Dots on yellow bubble
    final whitePaint = Paint()..color = Colors.white;
    for (int i = -1; i <= 1; i++) {
      canvas.drawCircle(Offset(cx - 18 + i * 12, cy - 10), 4, whitePaint);
    }

    // Dots on blue bubble
    for (int i = -1; i <= 1; i++) {
      canvas.drawCircle(Offset(cx + 18 + i * 12, cy - 10), 4, whitePaint);
    }

    // "Engage" text below
    final textPainter = TextPainter(
      text: const TextSpan(
        text: 'Engage',
        style: TextStyle(
          color: Color(0xFFFFAA00),
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset(cx - textPainter.width / 2, cy + 26));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
