import 'package:flutter/material.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

class MoviraHomeScreen extends StatefulWidget {
  const MoviraHomeScreen({
    super.key,
    required this.savedIds,
    required this.onToggleSave,
    required this.onOpenDance,
    required this.onOpenDiscover,
    required this.onOpenPractice,
  });

  final Set<String> savedIds;
  final ValueChanged<String> onToggleSave;
  final ValueChanged<FolkDance> onOpenDance;
  final VoidCallback onOpenDiscover;
  final ValueChanged<FolkDance> onOpenPractice;

  @override
  State<MoviraHomeScreen> createState() => _MoviraHomeScreenState();
}

class _MoviraHomeScreenState extends State<MoviraHomeScreen> {
  String _selectedRegion = 'All';
  static const _regions = ['All', 'India', 'Spain', 'Japan'];

  @override
  Widget build(BuildContext context) {
    final dances = _selectedRegion == 'All'
        ? kMoviraDances
        : kMoviraDances.where((d) => d.region == _selectedRegion).toList();
    final featured = kMoviraDances.first;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          MoviraSpacing.pagePad,
          14,
          MoviraSpacing.pagePad,
          MoviraSpacing.navBottomPad,
        ),
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good morning',
                      style: TextStyle(fontSize: 12, color: MoviraColors.muted),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Namaste, Aria',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: MoviraColors.softGold,
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(
                    color: MoviraColors.heritageGold.withValues(alpha: 0.45),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.local_fire_department_rounded,
                      size: 16,
                      color: Color(0xFFB47800),
                    ),
                    SizedBox(width: 4),
                    Text(
                      '7d',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF8A5A00),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          GestureDetector(
            onTap: () => widget.onOpenDance(featured),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: MoviraColors.heroGradient,
                borderRadius: BorderRadius.circular(MoviraSpacing.heroRadius),
                boxShadow: [
                  BoxShadow(
                    color: MoviraColors.deepPurple.withValues(alpha: 0.28),
                    blurRadius: 30,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: const Text(
                            '★ Featured Dance',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFFDE68A),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Garba Circle',
                          style: TextStyle(
                            fontFamily: 'Cinzel',
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Gujarat, India · 128 BPM · 5 steps',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.white.withValues(alpha: 0.88),
                          ),
                        ),
                        const SizedBox(height: 14),
                        FilledButton.icon(
                          onPressed: () => widget.onOpenDance(featured),
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: MoviraColors.deepPurple,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          icon: const Icon(Icons.play_arrow_rounded, size: 18),
                          label: const Text(
                            'Explore Dance',
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const MoviraEmblem(size: 98),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _regions.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final r = _regions[i];
                final active = r == _selectedRegion;
                return ChoiceChip(
                  label: Text(r),
                  selected: active,
                  onSelected: (_) => setState(() => _selectedRegion = r),
                  selectedColor: MoviraColors.deepPurple,
                  backgroundColor: MoviraColors.pureWhite,
                  labelStyle: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                    color: active ? Colors.white : MoviraColors.muted,
                  ),
                  side: BorderSide(
                    color: active
                        ? MoviraColors.deepPurple
                        : MoviraColors.lavenderBorder,
                  ),
                  shape: const StadiumBorder(),
                );
              },
            ),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Trending Traditions',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: MoviraColors.deepPurple,
                ),
              ),
              TextButton(
                onPressed: widget.onOpenDiscover,
                child: const Text('See all'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: dances.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.88,
            ),
            itemBuilder: (_, i) {
              final d = dances[i];
              return DanceGridCard(
                dance: d,
                isSaved: widget.savedIds.contains(d.id),
                onTap: () => widget.onOpenDance(d),
                onSaveTap: () => widget.onToggleSave(d.id),
              );
            },
          ),
        ],
      ),
    );
  }
}
