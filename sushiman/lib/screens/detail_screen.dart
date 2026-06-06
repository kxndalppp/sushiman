import 'package:flutter/material.dart';

class DetailScreen extends StatefulWidget {
  final Map<String, dynamic> item;
  const DetailScreen({super.key, required this.item});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int _quantity = 2;

  double get _totalPrice => widget.item['price'] * _quantity;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, size: 24, color: Color(0xFF2D2D2D)),
                  ),
                  const Icon(Icons.favorite_border, size: 24, color: Color(0xFF2D2D2D)),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero image area
                    Stack(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Sushi illustration
                              SizedBox(
                                width: 180,
                                height: 160,
                                child: CustomPaint(
                                  painter: LargeNigiriPainter(color: item['color'] as Color),
                                ),
                              ),
                              const Spacer(),
                              // Japanese characters (vertical)
                              const Padding(
                                padding: EdgeInsets.only(top: 12),
                                child: Text(
                                  '鮨\nオ\nリ',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 54,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1A1A1A),
                                    height: 1.05,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Rating
                          Row(
                            children: [
                              const Icon(Icons.star, size: 16, color: Color(0xFFFFC107)),
                              const SizedBox(width: 4),
                              Text(
                                item['rating'].toString(),
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF444444),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),

                          // Name
                          Text(
                            item['name'],
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Ingredients
                          const Text(
                            'Ingredients',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                          const SizedBox(height: 12),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                _IngredientChip(label: 'Rice', emoji: '🍚'),
                                const SizedBox(width: 10),
                                _IngredientChip(label: 'Tuna', emoji: '🐟'),
                                const SizedBox(width: 10),
                                _IngredientChip(label: 'Soy', emoji: '🫙'),
                              ],
                            ),
                          ),
                          const SizedBox(height: 22),

                          // Description
                          const Text(
                            'Description',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam, eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF666666),
                              height: 1.7,
                            ),
                          ),
                          const SizedBox(height: 100),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom bar
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFFB5353A),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
              ),
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${_totalPrice.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          _CircleButton(
                            icon: Icons.remove,
                            onTap: () {
                              if (_quantity > 1) setState(() => _quantity--);
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              '$_quantity',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          _CircleButton(
                            icon: Icons.add,
                            onTap: () => setState(() => _quantity++),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8E1F24),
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
                            'Buy Now',
                            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward, size: 20),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IngredientChip extends StatelessWidget {
  final String label;
  final String emoji;

  const _IngredientChip({required this.label, required this.emoji});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEEEEEE)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Color(0xFF333333),
            ),
          ),
        ],
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withOpacity(0.2),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}

class LargeNigiriPainter extends CustomPainter {
  final Color color;
  LargeNigiriPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2 + 10;

    // Shadow
    final shadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.12)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14);
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, cy + 40), width: size.width * 0.85, height: 24),
      shadowPaint,
    );

    // Rice
    final ricePaint = Paint()..color = const Color(0xFFF5F0E0);
    final ricePath = Path();
    ricePath.addOval(Rect.fromCenter(
      center: Offset(cx, cy + 18),
      width: size.width * 0.88,
      height: size.height * 0.42,
    ));
    canvas.drawPath(ricePath, ricePaint);

    // Rice shadow line
    final riceShadow = Paint()
      ..color = const Color(0xFFE8E0C8)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, cy + 18), width: size.width * 0.75, height: size.height * 0.3),
      riceShadow,
    );

    // Topping
    final toppingPaint = Paint()..color = color;
    final toppingPath = Path();
    toppingPath.moveTo(cx - size.width * 0.4, cy + 10);
    toppingPath.quadraticBezierTo(cx - size.width * 0.1, cy - 30, cx, cy - 34);
    toppingPath.quadraticBezierTo(cx + size.width * 0.1, cy - 30, cx + size.width * 0.4, cy + 10);
    toppingPath.quadraticBezierTo(cx, cy + 28, cx - size.width * 0.4, cy + 10);
    toppingPath.close();
    canvas.drawPath(toppingPath, toppingPaint);

    // Topping texture lines
    final linePaint = Paint()
      ..color = color.withOpacity(0.45)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    for (int i = -2; i <= 2; i++) {
      canvas.drawLine(
        Offset(cx + i * 14, cy - 20),
        Offset(cx + i * 14 + 6, cy + 8),
        linePaint,
      );
    }

    // Highlight
    final hlPaint = Paint()..color = Colors.white.withOpacity(0.35);
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx - 16, cy - 14), width: 36, height: 18),
      hlPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
