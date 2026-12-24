import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

/// Animated MOVIRA Splash Screen displaying the official logo, golden mandala
/// halo, floating shimmer particles, and tagline:
/// "Discover, Learn, Experience Culture".
class MoviraSplashScreen extends StatefulWidget {
  const MoviraSplashScreen({
    super.key,
    required this.onFinished,
    this.logoAssetPath,
    this.autoAdvanceAfter = const Duration(milliseconds: 3400),
  });

  final VoidCallback onFinished;
  final String? logoAssetPath;
  final Duration autoAdvanceAfter;

  @override
  State<MoviraSplashScreen> createState() => _MoviraSplashScreenState();
}

class _MoviraSplashScreenState extends State<MoviraSplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _intro;
  late final AnimationController _ambient;
  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _textFade;
  late final Animation<Offset> _textSlide;
  late final Animation<double> _dividerExpand;
  Timer? _advanceTimer;

  @override
  void initState() {
    super.initState();

    _intro = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1900),
    )..forward();

    _ambient = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 26),
    )..repeat();

    _logoScale = Tween<double>(begin: 0.78, end: 1.0).animate(
      CurvedAnimation(
        parent: _intro,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOutBack),
      ),
    );
    _logoFade = CurvedAnimation(
      parent: _intro,
      curve: const Interval(0.0, 0.42, curve: Curves.easeOut),
    );
    _dividerExpand = CurvedAnimation(
      parent: _intro,
      curve: const Interval(0.45, 0.78, curve: Curves.easeOutCubic),
    );
    _textFade = CurvedAnimation(
      parent: _intro,
      curve: const Interval(0.50, 0.92, curve: Curves.easeOut),
    );
    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.35),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _intro,
        curve: const Interval(0.50, 0.92, curve: Curves.easeOutCubic),
      ),
    );

    _advanceTimer = Timer(widget.autoAdvanceAfter, () {
      if (mounted) widget.onFinished();
    });
  }

  @override
  void dispose() {
    _advanceTimer?.cancel();
    _intro.dispose();
    _ambient.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTap: widget.onFinished,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -0.24),
              radius: 0.98,
              colors: [
                Color(0xFF6D28D9),
                Color(0xFF3B0764),
                Color(0xFF18042C),
              ],
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Rotating golden mandala halo
              AnimatedBuilder(
                animation: _ambient,
                builder: (_, __) => Transform.rotate(
                  angle: _ambient.value * 2 * math.pi,
                  child: CustomPaint(
                    size: const Size.square(360),
                    painter: _MandalaHaloPainter(),
                  ),
                ),
              ),

              // Floating subtle gold sparkle particles
              AnimatedBuilder(
                animation: _ambient,
                builder: (_, __) => CustomPaint(
                  size: Size.infinite,
                  painter: _GoldParticlesPainter(progress: _ambient.value),
                ),
              ),

              // Center brand lockup
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FadeTransition(
                      opacity: _logoFade,
                      child: ScaleTransition(
                        scale: _logoScale,
                        child: widget.logoAssetPath != null
                            ? Image.asset(
                                widget.logoAssetPath!,
                                width: 180,
                                height: 180,
                                fit: BoxFit.contain,
                              )
                            : const MoviraEmblem(size: 146),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SlideTransition(
                      position: _textSlide,
                      child: FadeTransition(
                        opacity: _textFade,
                        child: const Text(
                          'MOVIRA',
                          style: TextStyle(
                            fontFamily: 'Cinzel',
                            fontSize: 38,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 8,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Expanding gold diamond divider
                    AnimatedBuilder(
                      animation: _dividerExpand,
                      builder: (_, __) => Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 48 * _dividerExpand.value,
                            height: 1.2,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.transparent, MoviraColors.heritageGold],
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Transform.rotate(
                            angle: math.pi / 4,
                            child: Container(
                              width: 7 * _dividerExpand.value,
                              height: 7 * _dividerExpand.value,
                              color: MoviraColors.heritageGold,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            width: 48 * _dividerExpand.value,
                            height: 1.2,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [MoviraColors.heritageGold, Colors.transparent],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    SlideTransition(
                      position: _textSlide,
                      child: FadeTransition(
                        opacity: _textFade,
                        child: Text(
                          'Discover, Learn, Experience Culture',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 1.1,
                            color: Colors.white.withValues(alpha: 0.88),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Bottom progress bar
              Positioned(
                bottom: 52,
                child: Column(
                  children: [
                    Container(
                      width: 132,
                      height: 3,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: AnimatedBuilder(
                        animation: _intro,
                        builder: (_, __) => FractionallySizedBox(
                          alignment: Alignment.centerLeft,
                          widthFactor: _intro.value.clamp(0.08, 1.0),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: MoviraColors.goldGradient,
                              borderRadius: BorderRadius.circular(99),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Tap anywhere to continue',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.white.withValues(alpha: 0.56),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MandalaHaloPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final ring = Paint()
      ..color = MoviraColors.heritageGold.withValues(alpha: 0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1;

    canvas.drawCircle(center, size.width * 0.44, ring);
    canvas.drawCircle(center, size.width * 0.36, ring);
    canvas.drawCircle(center, size.width * 0.28, ring);

    for (var i = 0; i < 8; i++) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(i * math.pi / 4);
      final petal = Path()
        ..moveTo(0, -size.width * 0.48)
        ..quadraticBezierTo(14, -size.width * 0.38, 0, -size.width * 0.28)
        ..quadraticBezierTo(-14, -size.width * 0.38, 0, -size.width * 0.48);
      canvas.drawPath(petal, ring);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _GoldParticlesPainter extends CustomPainter {
  _GoldParticlesPainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    const seeds = [
      (0.14, 0.22, 2.2),
      (0.84, 0.18, 2.6),
      (0.22, 0.72, 1.9),
      (0.76, 0.68, 2.4),
      (0.46, 0.12, 1.8),
      (0.62, 0.84, 2.0),
      (0.88, 0.44, 1.6),
      (0.10, 0.48, 2.0),
    ];
    for (var i = 0; i < seeds.length; i++) {
      final (bx, by, r) = seeds[i];
      final drift = math.sin((progress * 2 * math.pi) + i) * 14;
      final alpha = 0.25 + 0.45 * (0.5 + 0.5 * math.sin((progress * 4 * math.pi) + i * 1.4));
      paint.color = const Color(0xFFFDE68A).withValues(alpha: alpha);
      canvas.drawCircle(
        Offset(size.width * bx, size.height * by + drift),
        r,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _GoldParticlesPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
