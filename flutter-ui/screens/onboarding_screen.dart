import 'package:flutter/material.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

class _OnboardSlide {
  const _OnboardSlide({
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.highlights,
    required this.gradient,
    required this.icon,
  });

  final String eyebrow;
  final String title;
  final String description;
  final List<String> highlights;
  final List<Color> gradient;
  final IconData icon;
}

/// Three-screen MOVIRA Onboarding flow:
/// 1. Discover Folk Dances
/// 2. Learn Their History
/// 3. Explore Cultural Traditions
class MoviraOnboardingScreen extends StatefulWidget {
  const MoviraOnboardingScreen({super.key, required this.onComplete});
  final VoidCallback onComplete;

  @override
  State<MoviraOnboardingScreen> createState() => _MoviraOnboardingScreenState();
}

class _MoviraOnboardingScreenState extends State<MoviraOnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;

  static const _slides = [
    _OnboardSlide(
      eyebrow: '01 · DISCOVER',
      title: 'Discover Folk Dances',
      description:
          'Browse vibrant folk traditions from India, Spain, West Africa, Japan, and Latin America with illustrated cards and rhythm previews.',
      highlights: ['80+ Styles', 'By Region', 'Smart Filters'],
      gradient: [Color(0xFF250645), Color(0xFF6D28D9), Color(0xFF8B5CF6)],
      icon: Icons.explore_rounded,
    ),
    _OnboardSlide(
      eyebrow: '02 · LEARN',
      title: 'Learn Their History',
      description:
          'Uncover the origins, stories, and meaning behind every gesture, then master authentic steps with slow-motion tempo guidance.',
      highlights: ['Origin Stories', 'Step Breakdown', 'Live BPM'],
      gradient: [Color(0xFF3B0764), Color(0xFF5B21B6), Color(0xFF9333EA)],
      icon: Icons.auto_stories_rounded,
    ),
    _OnboardSlide(
      eyebrow: '03 · EXPERIENCE',
      title: 'Explore Cultural Traditions',
      description:
          'Immerse yourself in festival music, traditional attire, and joyful community customs while building daily practice streaks.',
      highlights: ['Festival Music', 'Traditional Attire', 'Daily Streaks'],
      gradient: [Color(0xFF1F0638), Color(0xFF6D28D9), Color(0xFFA78BFA)],
      icon: Icons.public_rounded,
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_page == _slides.length - 1) {
      widget.onComplete();
    } else {
      _controller.nextPage(
        duration: const Duration(milliseconds: 380),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _back() {
    _controller.previousPage(
      duration: const Duration(milliseconds: 340),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _page == _slides.length - 1;
    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      body: SafeArea(
        child: Column(
          children: [
            // Top Brand Bar + Skip Button
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 12, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'MOVIRA',
                    style: TextStyle(
                      fontFamily: 'Cinzel',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 3,
                      color: MoviraColors.deepPurple,
                    ),
                  ),
                  AnimatedOpacity(
                    opacity: isLast ? 0 : 1,
                    duration: const Duration(milliseconds: 220),
                    child: IgnorePointer(
                      ignoring: isLast,
                      child: TextButton(
                        onPressed: widget.onComplete,
                        child: const Text(
                          'Skip',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: MoviraColors.imperialViolet,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Swipeable 3-Slide Carousel
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _slides.length,
                onPageChanged: (i) => setState(() => _page = i),
                itemBuilder: (context, index) {
                  final s = _slides[index];
                  return AnimatedBuilder(
                    animation: _controller,
                    builder: (_, child) {
                      double delta = 0;
                      if (_controller.position.haveDimensions) {
                        delta = (_controller.page ?? 0) - index;
                      }
                      final scale = (1 - (delta.abs() * 0.08)).clamp(0.9, 1.0);
                      return Transform.scale(scale: scale, child: child);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 22),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(32),
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: s.gradient,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: MoviraColors.deepPurple.withValues(alpha: 0.24),
                                    blurRadius: 32,
                                    offset: const Offset(0, 16),
                                  ),
                                ],
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Container(
                                    width: 210,
                                    height: 210,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: MoviraColors.heritageGold.withValues(alpha: 0.28),
                                        width: 1.5,
                                      ),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const MoviraEmblem(size: 120),
                                      const SizedBox(height: 16),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 7,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withValues(alpha: 0.16),
                                          borderRadius: BorderRadius.circular(99),
                                          border: Border.all(
                                            color: Colors.white.withValues(alpha: 0.26),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(s.icon, size: 15, color: const Color(0xFFFDE68A)),
                                            const SizedBox(width: 6),
                                            Text(
                                              s.eyebrow,
                                              style: const TextStyle(
                                                fontSize: 11,
                                                letterSpacing: 1.2,
                                                fontWeight: FontWeight.w800,
                                                color: Color(0xFFFDE68A),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 22),
                          Text(
                            s.title,
                            style: const TextStyle(
                              fontFamily: 'Cinzel',
                              fontSize: 25,
                              fontWeight: FontWeight.w700,
                              color: MoviraColors.deepPurple,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            s.description,
                            style: const TextStyle(
                              fontSize: 14,
                              height: 1.55,
                              color: MoviraColors.muted,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: s.highlights
                                .map(
                                  (h) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 11,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: MoviraColors.softLavender,
                                      borderRadius: BorderRadius.circular(99),
                                      border: Border.all(
                                        color: MoviraColors.lavenderBorder,
                                      ),
                                    ),
                                    child: Text(
                                      h,
                                      style: const TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        color: MoviraColors.imperialViolet,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 18),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // Animated Page Dots + Back / Next / Get Started Buttons
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 6, 22, 22),
              child: Column(
                children: [
                  Row(
                    children: List.generate(_slides.length, (i) {
                      final active = i == _page;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 260),
                        curve: Curves.easeOutCubic,
                        margin: const EdgeInsets.only(right: 7),
                        height: 7,
                        width: active ? 28 : 7,
                        decoration: BoxDecoration(
                          color: active
                              ? MoviraColors.imperialViolet
                              : const Color(0xFFE2D8F8),
                          borderRadius: BorderRadius.circular(99),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      if (_page > 0) ...[
                        OutlinedButton(
                          onPressed: _back,
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 15,
                            ),
                            side: const BorderSide(color: MoviraColors.lavenderBorder),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text(
                            'Back',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: MoviraColors.deepPurple,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                      ],
                      Expanded(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: MoviraColors.accentGradient,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: MoviraColors.imperialViolet.withValues(alpha: 0.4),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: FilledButton.icon(
                            onPressed: _next,
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              shadowColor: Colors.transparent,
                              padding: const EdgeInsets.symmetric(vertical: 15),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            iconAlignment: IconAlignment.end,
                            icon: Icon(
                              isLast
                                  ? Icons.auto_awesome_rounded
                                  : Icons.arrow_forward_rounded,
                              size: 18,
                            ),
                            label: Text(
                              isLast ? 'Get Started' : 'Next',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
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
