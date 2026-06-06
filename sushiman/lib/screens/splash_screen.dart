import 'package:flutter/material.dart';
import 'home_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB5353A),
      body: SafeArea(
        child: Stack(
          children: [
            // Background pattern (subtle sushi silhouette)
            Positioned.fill(
              child: Opacity(
                opacity: 0.08,
                child: CustomPaint(painter: BackgroundPatternPainter()),
              ),
            ),
            // Chopsticks diagonal
            Positioned(
              top: -20,
              right: -10,
              child: Transform.rotate(
                angle: -0.4,
                child: Container(
                  width: 12,
                  height: 420,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD4A853),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 10,
              right: 40,
              child: Transform.rotate(
                angle: -0.4,
                child: Container(
                  width: 10,
                  height: 410,
                  decoration: BoxDecoration(
                    color: const Color(0xFFC49840),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
            // Sushi roll illustration
            Positioned(
              left: 10,
              top: 140,
              child: _SushiRollIllustration(),
            ),
            // Japanese characters
            Positioned(
              right: 24,
              top: 160,
              child: Column(
                children: const [
                  Text('日', style: TextStyle(fontSize: 72, color: Colors.white, fontWeight: FontWeight.bold, height: 1.1)),
                  Text('本', style: TextStyle(fontSize: 72, color: Colors.white, fontWeight: FontWeight.bold, height: 1.1)),
                  Text('食', style: TextStyle(fontSize: 72, color: Colors.white, fontWeight: FontWeight.bold, height: 1.1)),
                ],
              ),
            ),
            // Bottom content
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'SUSHIMAN',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 3,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'THE TASTE OF\nJAPANESE FOOD',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        height: 1.1,
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Feel the taste of most populars Japanese\nfoods from anywhere and anytime.',
                      style: TextStyle(
                        color: Color(0xFFE8C0C0),
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 36),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const HomeScreen()),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF9E2B2F),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28),
                          ),
                          elevation: 0,
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Get Started',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward, size: 20),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SushiRollIllustration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 180,
      child: CustomPaint(painter: SushiRollPainter()),
    );
  }
}

class SushiRollPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width * 0.5;
    final cy = size.height * 0.5;
    final r = size.width * 0.42;

    // Shadow
    final shadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.25)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);
    canvas.drawOval(Rect.fromCenter(center: Offset(cx, cy + r * 0.3), width: r * 1.6, height: r * 0.4), shadowPaint);

    // Nori (dark green outer)
    final noriPaint = Paint()..color = const Color(0xFF1A3320);
    canvas.drawCircle(Offset(cx, cy), r, noriPaint);

    // Rice (white ring)
    final ricePaint = Paint()..color = const Color(0xFFF5F0E8);
    canvas.drawCircle(Offset(cx, cy), r * 0.82, ricePaint);

    // Salmon (inner)
    final salmonPaint = Paint()..color = const Color(0xFFE8674A);
    canvas.drawCircle(Offset(cx, cy), r * 0.55, salmonPaint);

    // Salmon highlight
    final highlightPaint = Paint()..color = const Color(0xFFFF8C6B).withOpacity(0.6);
    canvas.drawCircle(Offset(cx - r * 0.12, cy - r * 0.1), r * 0.2, highlightPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class BackgroundPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    // Draw subtle diamond pattern
    const spacing = 60.0;
    for (double x = -spacing; x < size.width + spacing; x += spacing) {
      for (double y = -spacing; y < size.height + spacing; y += spacing) {
        final path = Path()
          ..moveTo(x, y - 20)
          ..lineTo(x + 20, y)
          ..lineTo(x, y + 20)
          ..lineTo(x - 20, y)
          ..close();
        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
