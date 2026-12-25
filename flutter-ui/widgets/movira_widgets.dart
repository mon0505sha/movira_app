import 'package:flutter/material.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';

/// Custom painted minimal MOVIRA dancing silhouette emblem.
class MoviraEmblem extends StatelessWidget {
  const MoviraEmblem({super.key, this.size = 64});
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size.square(size), painter: _MoviraEmblemPainter());
  }
}

class _MoviraEmblemPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 100;
    final gold = Paint()
      ..color = MoviraColors.heritageGold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2 * s
      ..strokeCap = StrokeCap.round;

    final arc = Path()
      ..moveTo(26 * s, 68 * s)
      ..cubicTo(20 * s, 48 * s, 28 * s, 26 * s, 50 * s, 18 * s);
    canvas.drawPath(arc, gold);

    final skirt = Path()
      ..moveTo(46 * s, 46 * s)
      ..cubicTo(30 * s, 54 * s, 24 * s, 66 * s, 28 * s, 76 * s)
      ..cubicTo(42 * s, 84 * s, 68 * s, 78 * s, 76 * s, 60 * s)
      ..cubicTo(74 * s, 50 * s, 62 * s, 48 * s, 46 * s, 46 * s)
      ..close();
    canvas.drawPath(skirt, Paint()..color = MoviraColors.heritageGold);

    final white = Paint()..color = MoviraColors.pureWhite;
    canvas.drawCircle(Offset(54 * s, 28 * s), 6 * s, white);

    final body = Path()
      ..moveTo(51 * s, 35 * s)
      ..cubicTo(58 * s, 36 * s, 66 * s, 30 * s, 74 * s, 22 * s)
      ..cubicTo(70 * s, 36 * s, 62 * s, 44 * s, 54 * s, 46 * s)
      ..cubicTo(46 * s, 48 * s, 40 * s, 40 * s, 30 * s, 46 * s)
      ..cubicTo(36 * s, 38 * s, 44 * s, 34 * s, 51 * s, 35 * s)
      ..close();
    canvas.drawPath(body, white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class MoviraBottomNav extends StatelessWidget {
  const MoviraBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.home_rounded, 'Home'),
      (Icons.explore_rounded, 'Explore'),
      (Icons.bookmark_rounded, 'Saved'),
      (Icons.person_rounded, 'Profile'),
    ];

    return Padding(
      padding: EdgeInsets.fromLTRB(
        14,
        0,
        14,
        MediaQuery.of(context).padding.bottom + 14,
      ),
      child: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: MoviraColors.pureWhite.withValues(alpha: 0.96),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: MoviraColors.lavenderBorder),
          boxShadow: [
            BoxShadow(
              color: MoviraColors.deepPurple.withValues(alpha: 0.16),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Row(
          children: List.generate(items.length, (i) {
            final active = i == currentIndex;
            return Expanded(
              child: GestureDetector(
                onTap: () => onTap(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  curve: Curves.easeOutCubic,
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  decoration: BoxDecoration(
                    gradient: active ? MoviraColors.accentGradient : null,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        items[i].$1,
                        size: 20,
                        color: active ? Colors.white : MoviraColors.muted,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        items[i].$2,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: active ? Colors.white : MoviraColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class DanceGridCard extends StatelessWidget {
  const DanceGridCard({
    super.key,
    required this.dance,
    required this.isSaved,
    required this.onTap,
    required this.onSaveTap,
  });

  final FolkDance dance;
  final bool isSaved;
  final VoidCallback onTap;
  final VoidCallback onSaveTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: MoviraColors.pureWhite,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: MoviraColors.lavenderBorder),
          boxShadow: [
            BoxShadow(
              color: MoviraColors.imperialViolet.withValues(alpha: 0.08),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: dance.gradientColors,
                  ),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      dance.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Center(child: MoviraEmblem(size: 74)),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.12),
                            Colors.black.withValues(alpha: 0.45),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: InkWell(
                        onTap: onSaveTap,
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                            color: isSaved
                                ? Colors.white
                                : Colors.white.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            isSaved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            size: 16,
                            color: isSaved
                                ? MoviraColors.heritageGold
                                : Colors.white,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 8,
                      bottom: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.94),
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          dance.level,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: MoviraColors.deepPurple,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dance.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: MoviraColors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${dance.state}, ${dance.country}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: MoviraColors.imperialViolet,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dance.shortDescription,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      height: 1.3,
                      color: MoviraColors.muted,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Explore More →',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: MoviraColors.deepPurple,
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

class MoviraDanceArtwork extends StatelessWidget {
  const MoviraDanceArtwork({
    super.key,
    required this.artworkKey,
    this.size = 64,
    this.imageUrl,
  });

  final String artworkKey;
  final double size;
  final String? imageUrl;

  static const Map<String, IconData> _icons = {
    'lotus': Icons.spa_rounded,
    'dhol': Icons.music_note_rounded,
    'fan': Icons.auto_awesome_rounded,
    'waves': Icons.waves_rounded,
    'duo': Icons.favorite_rounded,
    'shield': Icons.shield_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final icon = _icons[artworkKey] ?? Icons.auto_awesome_rounded;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.14),
        border: Border.all(
          color: const Color(0xFFFDE68A).withValues(alpha: 0.45),
          width: 1.5,
        ),
      ),
      child: Icon(
        icon,
        size: size * 0.52,
        color: const Color(0xFFFDE68A),
      ),
    );
  }
}
