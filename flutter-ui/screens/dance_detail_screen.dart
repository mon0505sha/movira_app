import 'package:flutter/material.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

class MoviraDetailScreen extends StatelessWidget {
  const MoviraDetailScreen({
    super.key,
    required this.dance,
    required this.isSaved,
    required this.onToggleSave,
    required this.onStartPractice,
  });

  final FolkDance dance;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onStartPractice;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 260,
                pinned: true,
                backgroundColor: dance.gradientColors.first,
                foregroundColor: Colors.white,
                actions: [
                  IconButton(
                    onPressed: onToggleSave,
                    icon: Icon(isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: dance.gradientColors,
                      ),
                    ),
                    child: const Center(child: MoviraEmblem(size: 118)),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dance.name,
                        style: const TextStyle(
                          fontFamily: 'Cinzel',
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: MoviraColors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${dance.origin} · ${dance.level} · ${dance.duration} · ${dance.bpm} BPM',
                        style: const TextStyle(color: MoviraColors.muted, fontSize: 13),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        dance.story,
                        style: const TextStyle(fontSize: 14, height: 1.6, color: MoviraColors.ink),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Step-by-Step Breakdown',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: MoviraColors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ...List.generate(dance.steps.length, (i) {
                        final s = dance.steps[i];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: MoviraColors.surfaceTint,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: MoviraColors.lavenderBorder),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 15,
                                backgroundColor: MoviraColors.softGold,
                                child: Text(
                                  '${i + 1}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF8A5A00),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      s.title,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        color: MoviraColors.deepPurple,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      s.description,
                                      style: const TextStyle(fontSize: 12, color: MoviraColors.muted),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            left: 18,
            right: 18,
            bottom: MediaQuery.of(context).padding.bottom + 18,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: MoviraColors.accentGradient,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: MoviraColors.imperialViolet.withValues(alpha: 0.4),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: FilledButton.icon(
                onPressed: onStartPractice,
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text(
                  'Start Guided Practice',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
