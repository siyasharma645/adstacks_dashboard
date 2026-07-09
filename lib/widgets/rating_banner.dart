import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class RatingBanner extends StatefulWidget {
  const RatingBanner({super.key});

  @override
  State<RatingBanner> createState() => _RatingBannerState();
}

class _RatingBannerState extends State<RatingBanner> {
  bool _expanded = false;

  void _toggle() => setState(() => _expanded = !_expanded);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadii.card),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(28),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.bannerGradientStart, AppColors.bannerGradientEnd],
          ),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [

            const _ShapeBackground(),


            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('ETHEREUM 2.0',
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                        letterSpacing: 1)),
                const SizedBox(height: 10),
                const Text('Top Rating\nProject',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 26,
                        height: 1.2)),
                const SizedBox(height: 10),
                SizedBox(
                  width: 220,
                  child: Text(
                    'Trending project and high rating\nProject Created by team.',
                    style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 13, height: 1.4),
                  ),
                ),
                const SizedBox(height: 20),
                InkWell(
                  onTap: _toggle,
                  borderRadius: BorderRadius.circular(AppRadii.pill),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _expanded ? 'Show Less' : 'Learn More.',
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryPurple,
                          ),
                        ),
                        const SizedBox(width: 6),
                        AnimatedRotation(
                          turns: _expanded ? 0.5 : 0,
                          duration: const Duration(milliseconds: 250),
                          child: const Icon(Icons.keyboard_arrow_down_rounded,
                              size: 18, color: AppColors.primaryPurple),
                        ),
                      ],
                    ),
                  ),
                ),

                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  alignment: Alignment.topLeft,
                  child: _expanded ? _buildExpandedContent() : const SizedBox(width: double.infinity),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandedContent() {
    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 1,
            color: Colors.white.withOpacity(0.2),
          ),
          const SizedBox(height: 18),
          Row(
            children: const [
              _StatItem(label: 'Floor Price', value: '2.4 ETH'),
              SizedBox(width: 28),
              _StatItem(label: '24h Volume', value: '128 ETH'),
              SizedBox(width: 28),
              _StatItem(label: 'Rating', value: '4.9 / 5'),
            ],
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: 320,
            child: Text(
              'Ethereum 2.0 is a series of upgrades focused on scalability, '
                  'security, and sustainability. This project has consistently '
                  'ranked among the top-rated by the community this quarter.',
              style: TextStyle(color: Colors.white.withOpacity(0.85), fontSize: 12.5, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15)),
        const SizedBox(height: 4),
        Text(label,
            style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11)),
      ],
    );
  }
}

class _ShapeBackground extends StatelessWidget {
  const _ShapeBackground();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Stack(
          clipBehavior: Clip.none,
          children: [

            Positioned(
              right: -20,
              top: -30,
              child: Transform.rotate(
                angle: -0.35,
                child: Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()..scale(1.0, 0.55),
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black.withOpacity(0.85), width: 22),
                      gradient: RadialGradient(
                        colors: [Colors.black.withOpacity(0.0), Colors.black.withOpacity(0.15)],
                      ),
                    ),
                  ),
                ),
              ),
            ),


            Positioned(
              right: 10,
              top: -6,
              child: Transform.rotate(
                angle: 0.7,
                child: Container(
                  width: 46,
                  height: 22,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF7FDBEA), Color(0xFF4C7EF3)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              right: 30,
              top: 46,
              child: CustomPaint(
                size: const Size(78, 70),
                painter: _PyramidPainter(),
              ),
            ),

            Positioned(
              right: 96,
              top: 88,
              child: Transform.rotate(
                angle: -0.65,
                child: Container(
                  width: 78,
                  height: 26,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF5B8DEF), Color(0xFF7FB2F0)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 8, offset: const Offset(2, 4)),
                    ],
                  ),
                ),
              ),
            ),


            Positioned(
              right: 40,
              bottom: -34,
              child: Container(
                width: 78,
                height: 78,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    center: const Alignment(-0.3, -0.3),
                    colors: [
                      const Color(0xFF6FE7C8).withOpacity(0.95),
                      const Color(0xFF2ECC9A).withOpacity(0.9),
                    ],
                  ),
                ),
              ),
            ),


            Positioned(
              right: -30,
              bottom: -30,
              child: Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PyramidPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final top = Offset(size.width * 0.5, 0);
    final left = Offset(0, size.height);
    final right = Offset(size.width, size.height * 0.85);
    final bottomMid = Offset(size.width * 0.55, size.height * 0.65);

    final leftFace = Path()
      ..moveTo(top.dx, top.dy)
      ..lineTo(left.dx, left.dy)
      ..lineTo(bottomMid.dx, bottomMid.dy)
      ..close();

    final rightFace = Path()
      ..moveTo(top.dx, top.dy)
      ..lineTo(right.dx, right.dy)
      ..lineTo(bottomMid.dx, bottomMid.dy)
      ..close();

    final leftPaint = Paint()..color = const Color(0xFFB169E8);
    final rightPaint = Paint()..color = const Color(0xFF8B4FD1);

    canvas.drawPath(leftFace, leftPaint);
    canvas.drawPath(rightFace, rightPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}