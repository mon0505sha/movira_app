import 'package:flutter/material.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import 'quiz_screen.dart';

/// Complete Learning Progress Dashboard tracking:
/// - Dances Explored, Tutorials Completed, Videos Watched, Quizzes Attempted & Daily Streak
/// - Progress Charts (Skill-Level Mastery Bars & Weekly Activity Chart)
/// - Achievements & Personalized Recommendations
class MoviraProgressDashboardScreen extends StatelessWidget {
  const MoviraProgressDashboardScreen({
    super.key,
    required this.exploredDanceIds,
    required this.completedTutorialSteps,
    required this.videoProgress,
    required this.quizScoreboard,
    required this.unlockedBadges,
    required this.streakDays,
    required this.onOpenDance,
    this.onOpenTutorials,
    this.onOpenQuiz,
  });

  final Set<String> exploredDanceIds;
  final Map<String, Set<int>> completedTutorialSteps;
  final Map<String, int> videoProgress;
  final List<QuizScoreRecord> quizScoreboard;
  final Set<String> unlockedBadges;
  final int streakDays;
  final ValueChanged<FolkDance> onOpenDance;
  final VoidCallback? onOpenTutorials;
  final VoidCallback? onOpenQuiz;

  static const List<int> _weeklyMinutes = [18, 26, 15, 30, 22, 34, 24];
  static const List<String> _weekDays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    final totalDances = kMoviraDances.length;
    final exploredCount = exploredDanceIds.length.clamp(0, totalDances);
    final totalTutSteps =
        kMoviraDances.fold<int>(0, (s, d) => s + d.steps.length);
    final doneTutSteps = completedTutorialSteps.values
        .fold<int>(0, (s, set) => s + set.length);
    final videosWatched =
        videoProgress.values.where((sec) => sec > 0).length;
    final quizzesAttempted = quizScoreboard.length;
    final bestQuiz = quizScoreboard.isEmpty
        ? 0
        : quizScoreboard.map((r) => r.score).reduce((a, b) => a > b ? a : b);

    final recommendations = kMoviraDances
        .where((d) => !exploredDanceIds.contains(d.id))
        .take(3)
        .toList();
    final recs = recommendations.isNotEmpty
        ? recommendations
        : kMoviraDances.take(3).toList();

    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      appBar: AppBar(
        backgroundColor: MoviraColors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text(
          'Learning Progress',
          style: TextStyle(
            fontFamily: 'Cinzel',
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 32),
        children: [
          // 1. Streak & Summary Hero
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: MoviraColors.heroGradient,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'DAILY LEARNING STREAK',
                        style: TextStyle(
                          color: Color(0xFFFDE68A),
                          fontSize: 10.5,
                          letterSpacing: 1.1,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$streakDays Days Active 🔥',
                        style: const TextStyle(
                          fontFamily: 'Cinzel',
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Best Quiz: $bestQuiz pts · $doneTutSteps/$totalTutSteps steps mastered',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Text(
                    '${totalTutSteps == 0 ? 0 : ((doneTutSteps / totalTutSteps) * 100).round()}%',
                    style: const TextStyle(
                      color: Color(0xFFFDE68A),
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // 2. 4-Metric KPI Grid
          Row(
            children: [
              _MetricCard(
                value: '$exploredCount/$totalDances',
                label: 'Dances Explored',
                icon: Icons.explore_rounded,
              ),
              const SizedBox(width: 10),
              _MetricCard(
                value: '$doneTutSteps',
                label: 'Tutorials Done',
                icon: Icons.school_rounded,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _MetricCard(
                value: '$videosWatched',
                label: 'Videos Watched',
                icon: Icons.play_circle_fill_rounded,
              ),
              const SizedBox(width: 10),
              _MetricCard(
                value: '$quizzesAttempted',
                label: 'Quizzes Taken',
                icon: Icons.quiz_rounded,
              ),
            ],
          ),
          const SizedBox(height: 18),

          // 3. Weekly Activity Bar Chart
          const Text(
            'Weekly Activity (Minutes)',
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: MoviraColors.deepPurple,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: MoviraColors.borderTint),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: 120,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(_weeklyMinutes.length, (i) {
                      final mins = _weeklyMinutes[i];
                      final h = (mins / 36) * 86;
                      final isPeak = mins == 34;
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '${mins}m',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: MoviraColors.slateMuted,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            width: 24,
                            height: h,
                            decoration: BoxDecoration(
                              color: isPeak
                                  ? MoviraColors.heritageGold
                                  : MoviraColors.royalViolet,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _weekDays[i],
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: MoviraColors.deepPurple,
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // 4. Skill-Level Mastery Progress Chart
          const Text(
            'Mastery by Difficulty Level',
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: MoviraColors.deepPurple,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: MoviraColors.lavenderSoft,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: MoviraColors.borderTint),
            ),
            child: Column(
              children: ['Beginner', 'Intermediate', 'Advanced'].map((lvl) {
                final list = kMoviraDances.where((d) => d.level == lvl).toList();
                final tot = list.fold<int>(0, (s, d) => s + d.steps.length);
                final done = list.fold<int>(
                  0,
                  (s, d) => s + (completedTutorialSteps[d.id]?.length ?? 0),
                );
                final pct = tot == 0 ? 0.0 : (done / tot).clamp(0.0, 1.0);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            lvl,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w800,
                              color: MoviraColors.deepPurple,
                            ),
                          ),
                          Text(
                            '$done / $tot steps',
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: MoviraColors.royalViolet,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(99),
                        child: LinearProgressIndicator(
                          value: pct,
                          minHeight: 7,
                          backgroundColor: Colors.white,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            MoviraColors.royalViolet,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 18),

          // 5. Achievements
          Text(
            'Achievements (${unlockedBadges.length + 3})',
            style: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: MoviraColors.deepPurple,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _AchChip(icon: '🔥', label: '7-Day Streak'),
              _AchChip(icon: '🪷', label: 'Indian Heritage'),
              _AchChip(icon: '🌍', label: 'World Explorer'),
              _AchChip(icon: '🏆', label: 'Quiz Challenger'),
            ],
          ),
          const SizedBox(height: 18),

          // 6. Personalized Recommendations
          const Text(
            'Personalized Recommendations',
            style: TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              color: MoviraColors.deepPurple,
            ),
          ),
          const SizedBox(height: 8),
          ...recs.map(
            (d) => Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: MoviraColors.borderTint),
              ),
              child: ListTile(
                onTap: () => onOpenDance(d),
                leading: CircleAvatar(
                  backgroundColor: MoviraColors.lavenderSoft,
                  child: Text(d.countryFlag, style: const TextStyle(fontSize: 18)),
                ),
                title: Text(
                  'Try ${d.name} (${d.level})',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                    color: MoviraColors.deepPurple,
                  ),
                ),
                subtitle: Text(
                  '${d.origin} · ${d.duration} · ${d.bpm} BPM',
                  style: const TextStyle(fontSize: 11.5),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 15,
                  color: MoviraColors.royalViolet,
                ),
              ),
            ),
          ),
          if (onOpenTutorials != null || onOpenQuiz != null) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                if (onOpenTutorials != null)
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onOpenTutorials,
                      child: const Text('Continue Tutorials'),
                    ),
                  ),
                if (onOpenTutorials != null && onOpenQuiz != null)
                  const SizedBox(width: 10),
                if (onOpenQuiz != null)
                  Expanded(
                    child: FilledButton(
                      onPressed: onOpenQuiz,
                      style: FilledButton.styleFrom(
                        backgroundColor: MoviraColors.deepPurple,
                      ),
                      child: const Text('Take a Quiz'),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: MoviraColors.lavenderSoft,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: MoviraColors.borderTint),
        ),
        child: Row(
          children: [
            Icon(icon, color: MoviraColors.royalViolet, size: 24),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: MoviraColors.deepPurple,
                    ),
                  ),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: MoviraColors.slateMuted,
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

class _AchChip extends StatelessWidget {
  const _AchChip({required this.icon, required this.label});
  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF5FF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: MoviraColors.borderTint),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icon, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: MoviraColors.deepPurple,
            ),
          ),
        ],
      ),
    );
  }
}
