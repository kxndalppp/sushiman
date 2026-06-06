import 'package:flutter/material.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategory = 0;
  final List<String> _categories = ['Sushi', 'Ramen'];

  final List<Map<String, dynamic>> _menuItems = [
    {
      'name': 'Original Sushi',
      'price': 21.00,
      'rating': 4.8,
      'type': 'nigiri_salmon',
      'color': Color(0xFFE8674A),
    },
    {
      'name': 'Shrimp Sushi',
      'price': 23.00,
      'rating': 4.8,
      'type': 'nigiri_shrimp',
      'color': Color(0xFFFF9A6C),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.menu, size: 26, color: Color(0xFF2D2D2D)),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 16, color: Color(0xFFB5353A)),
                      const SizedBox(width: 4),
                      const Text(
                        'Jakarta',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2D2D2D),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFB5B5),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text('😊', style: TextStyle(fontSize: 20)),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Promo banner
                    Container(
                      width: double.infinity,
                      height: 110,
                      decoration: BoxDecoration(
                        color: const Color(0xFFB5353A),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            left: 20,
                            top: 22,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Get 32% Promo',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Text(
                                    'Buy Food',
                                    style: TextStyle(
                                      color: Color(0xFFB5353A),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            right: -10,
                            top: -10,
                            child: SizedBox(
                              width: 120,
                              height: 120,
                              child: CustomPaint(painter: ShrimpIllustrationPainter()),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Search bar
                    Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8F8F8),
                        borderRadius: BorderRadius.circular(25),
                        border: Border.all(color: const Color(0xFFEEEEEE)),
                      ),
                      child: const Row(
                        children: [
                          SizedBox(width: 16),
                          Icon(Icons.search, color: Color(0xFFAAAAAA), size: 20),
                          SizedBox(width: 10),
                          Text(
                            'Search here',
                            style: TextStyle(color: Color(0xFFAAAAAA), fontSize: 14),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Category tabs
                    Row(
                      children: List.generate(_categories.length, (i) {
                        final selected = i == _selectedCategory;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedCategory = i),
                          child: Container(
                            margin: const EdgeInsets.only(right: 12),
                            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                            decoration: BoxDecoration(
                              color: selected ? Colors.white : Colors.transparent,
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: selected ? const Color(0xFFEEEEEE) : Colors.transparent,
                                width: 1,
                              ),
                              boxShadow: selected
                                  ? [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 2))]
                                  : [],
                            ),
                            child: Row(
                              children: [
                                Text(i == 0 ? '🍣' : '🍜', style: const TextStyle(fontSize: 16)),
                                const SizedBox(width: 6),
                                Text(
                                  _categories[i],
                                  style: TextStyle(
                                    color: selected ? const Color(0xFFB5353A) : const Color(0xFF888888),
                                    fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 20),

                    // Menu grid
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.85,
                      ),
                      itemCount: _menuItems.length,
                      itemBuilder: (ctx, i) {
                        final item = _menuItems[i];
                        return GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => DetailScreen(item: item)),
                          ),
                          child: _MenuCard(item: item),
                        );
                      },
                    ),

                    const SizedBox(height: 24),

                    // Popular Food section
                    const Text(
                      'Popular Food',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    const SizedBox(height: 14),

                    _PopularFoodCard(
                      name: 'Salmon Eggs',
                      price: 21.00,
                      rating: 5.0,
                    ),
                    const SizedBox(height: 32),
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

class _MenuCard extends StatelessWidget {
  final Map<String, dynamic> item;
  const _MenuCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFEEEEEE)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 4)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Icon(Icons.favorite_border, size: 20, color: Colors.grey[300]),
            ),
            Expanded(
              child: Center(
                child: SizedBox(
                  width: 100,
                  height: 80,
                  child: CustomPaint(
                    painter: NigiriPainter(color: item['color'] as Color),
                  ),
                ),
              ),
            ),
            Text(
              item['name'],
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '\$${item['price'].toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A1A),
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
                    const SizedBox(width: 3),
                    Text(
                      item['rating'].toString(),
                      style: const TextStyle(fontSize: 12, color: Color(0xFF888888)),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PopularFoodCard extends StatelessWidget {
  final String name;
  final double price;
  final double rating;

  const _PopularFoodCard({required this.name, required this.price, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEEEEEE)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 60,
            height: 60,
            child: CustomPaint(painter: GunkanPainter()),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                const SizedBox(height: 4),
                Text('\$${price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 14, color: Color(0xFF444444))),
              ],
            ),
          ),
          Row(
            children: [
              const Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
              const SizedBox(width: 3),
              Text(rating.toStringAsFixed(1), style: const TextStyle(fontSize: 12, color: Color(0xFF888888))),
            ],
          ),
          const SizedBox(width: 10),
          Icon(Icons.favorite_border, size: 20, color: Colors.grey[300]),
        ],
      ),
    );
  }
}

// Painters for food illustrations
class NigiriPainter extends CustomPainter {
  final Color color;
  NigiriPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    // Rice base (oval)
    final ricePaint = Paint()..color = const Color(0xFFF5F0E0);
    final ricePath = Path();
    ricePath.addOval(Rect.fromCenter(
      center: Offset(cx, cy + 12),
      width: size.width * 0.9,
      height: size.height * 0.5,
    ));
    canvas.drawPath(ricePath, ricePaint);

    // Topping
    final toppingPaint = Paint()..color = color;
    final toppingPath = Path();
    toppingPath.moveTo(cx - size.width * 0.4, cy + 10);
    toppingPath.quadraticBezierTo(cx, cy - 20, cx + size.width * 0.4, cy + 10);
    toppingPath.quadraticBezierTo(cx, cy + 25, cx - size.width * 0.4, cy + 10);
    toppingPath.close();
    canvas.drawPath(toppingPath, toppingPaint);

    // Highlight
    final hlPaint = Paint()..color = color.withOpacity(0.4);
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx - 8, cy - 4), width: 20, height: 10),
      hlPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class ShrimpIllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFFFF7B54);

    // Simple shrimp body
    final path = Path();
    path.moveTo(size.width * 0.3, size.height * 0.2);
    path.quadraticBezierTo(size.width * 0.8, size.height * 0.1, size.width * 0.9, size.height * 0.4);
    path.quadraticBezierTo(size.width * 0.95, size.height * 0.7, size.width * 0.7, size.height * 0.85);
    path.quadraticBezierTo(size.width * 0.4, size.height * 0.95, size.width * 0.2, size.height * 0.8);
    path.quadraticBezierTo(size.width * 0.05, size.height * 0.6, size.width * 0.1, size.height * 0.4);
    path.quadraticBezierTo(size.width * 0.15, size.height * 0.1, size.width * 0.3, size.height * 0.2);
    canvas.drawPath(path, paint);

    final hlPaint = Paint()..color = const Color(0xFFFFAA80).withOpacity(0.5);
    canvas.drawOval(Rect.fromCenter(
      center: Offset(size.width * 0.5, size.height * 0.4),
      width: size.width * 0.4,
      height: size.height * 0.2,
    ), hlPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

class GunkanPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Nori wrap
    final noriPaint = Paint()..color = const Color(0xFF1A3320);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.1, size.height * 0.4, size.width * 0.8, size.height * 0.5),
        const Radius.circular(4),
      ),
      noriPaint,
    );

    // Rice
    final ricePaint = Paint()..color = const Color(0xFFF5F0E0);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width * 0.15, size.height * 0.35, size.width * 0.7, size.height * 0.3),
        const Radius.circular(3),
      ),
      ricePaint,
    );

    // Salmon eggs (orange dots)
    final eggPaint = Paint()..color = const Color(0xFFFF6B35);
    const dotPositions = [
      [0.25, 0.22], [0.4, 0.15], [0.55, 0.22], [0.7, 0.15],
      [0.32, 0.3], [0.48, 0.28], [0.63, 0.3],
    ];
    for (final pos in dotPositions) {
      canvas.drawCircle(
        Offset(size.width * pos[0], size.height * pos[1]),
        size.width * 0.07,
        eggPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
