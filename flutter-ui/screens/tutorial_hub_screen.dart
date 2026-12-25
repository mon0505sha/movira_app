import 'dart:async';
import 'package:flutter/material.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

/// Interactive Dance Tutorial Hub & Step-by-Step Trainer:
/// - Divided into Beginner, Intermediate, and Advanced levels
/// - Displays each dance step with visual artwork/image, video preview,
///   step description, and actionable practice instructions
/// - Includes Previous Step, Repeat, Next Step, and Completed buttons
/// - Tracks overall and per-level learning progress
class MoviraTutorialHubScreen extends StatefulWidget {
  const MoviraTutorialHubScreen({
    super.key,
    required this.completedSteps,
    required this.onToggleStepCompleted,
    this.onOpenVideoForDance,
  });

  final Map<String, Set<int>> completedSteps;
  final void Function(String danceId, int stepIndex) onToggleStepCompleted;
  final ValueChanged<String>? onOpenVideoForDance;

  @override
  State<MoviraTutorialHubScreen> createState() =>
      _MoviraTutorialHubScreenState();
}

class _MoviraTutorialHubScreenState extends State<MoviraTutorialHubScreen> {
  String _selectedLevel = 'Beginner';
  late FolkDance _activeDance;
  int _stepIndex = 0;
  int _repeatCount = 0;
  bool _beatPlaying = false;
  Timer? _beatTimer;
  int _beatTick = 0;

  static const List<String> _levels = [
    'Beginner',
    'Intermediate',
    'Advanced',
  ];

  @override
  void initState() {
    super.initState();
    _activeDance = kMoviraDances.firstWhere(
      (d) => d.level == _selectedLevel,
      orElse: () => kMoviraDances.first,
    );
  }

  @override
  void dispose() {
    _beatTimer?.cancel();
    super.dispose();
  }

  List<FolkDance> _dancesForLevel(String level) =>
      kMoviraDances.where((d) => d.level == level).toList();

  int _totalStepsCount(List<FolkDance> list) =>
      list.fold(0, (sum, d) => sum + d.steps.length);

  int _doneStepsCount(List<FolkDance> list) => list.fold(
        0,
        (sum, d) =>
            sum + (widget.completedSteps[d.id]?.length ?? 0).clamp(0, d.steps.length),
      );

  void _selectLevel(String level) {
    final list = _dancesForLevel(level);
    setState(() {
      _selectedLevel = level;
      if (list.isNotEmpty) {
        _activeDance = list.first;
        _stepIndex = 0;
        _repeatCount = 0;
      }
    });
  }

  void _selectDance(FolkDance d) {
    _stopBeat();
    setState(() {
      _activeDance = d;
      _stepIndex = 0;
      _repeatCount = 0;
    });
  }

  void _prevStep() {
    setState(() {
      _stepIndex =
          (_stepIndex - 1 + _activeDance.steps.length) % _activeDance.steps.length;
      _repeatCount = 0;
    });
  }

  void _nextStep() {
    setState(() {
      _stepIndex = (_stepIndex + 1) % _activeDance.steps.length;
      _repeatCount = 0;
    });
  }

  void _repeatStep() {
    setState(() {
      _repeatCount += 1;
      _beatTick = 0;
      _beatPlaying = true;
    });
    _startBeat();
  }

  void _startBeat() {
    _beatTimer?.cancel();
    final ms = (60000 / _activeDance.bpm).round().clamp(350, 900);
    _beatTimer = Timer.periodic(Duration(milliseconds: ms), (_) {
      if (!mounted || !_beatPlaying) return;
      setState(() => _beatTick = (_beatTick + 1) % 8);
    });
  }

  void _stopBeat() {
    _beatTimer?.cancel();
    _beatPlaying = false;
  }

  void _toggleBeat() {
    if (_beatPlaying) {
      setState(_stopBeat);
    } else {
      setState(() => _beatPlaying = true);
      _startBeat();
    }
  }

  String _practiceInstruction(FolkDance dance, DanceStep step, int index) {
    return 'Practice Cue (${dance.bpm} BPM · ${dance.level}): '
        'Count 1–8 steadily with ${dance.music}. '
        'Repeat "${step.title}" slowly 4 times focusing on posture and balance, '
        'then match the full tempo for step ${index + 1}.';
  }

  void _showStepVideoPreview(DanceStep step) {
    final vid = _activeDance.videos.isNotEmpty ? _activeDance.videos.first : null;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF1A0833),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    '${_activeDance.name} · Step ${_stepIndex + 1} Video',
                    style: const TextStyle(
                      color: Color(0xFFFDE68A),
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.pop(ctx),
                  icon: const Icon(Icons.close_rounded, color: Colors.white),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Container(
              height: 165,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: _activeDance.gradientColors),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  MoviraDanceArtwork(
                    artworkKey: _activeDance.artworkKey,
                    size: 104,
                  ),
                  Positioned(
                    bottom: 10,
                    left: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${step.title}: ${step.description}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              vid?.title ?? '${_activeDance.name} Guided Step Video',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              vid?.channel ?? 'Movira Guided Tutorial',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.72),
                fontSize: 11.5,
              ),
            ),
            if (widget.onOpenVideoForDance != null) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pop(ctx);
                    widget.onOpenVideoForDance!('${_activeDance.id}_v0');
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFFDE68A),
                    foregroundColor: MoviraColors.deepPurple,
                  ),
                  icon: const Icon(Icons.play_circle_fill_rounded),
                  label: const Text('Open Full Video Learning Studio'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allTotal = _totalStepsCount(kMoviraDances);
    final allDone = _doneStepsCount(kMoviraDances);
    final overallPct = allTotal == 0 ? 0.0 : allDone / allTotal;

    final levelDances = _dancesForLevel(_selectedLevel);
    final step = _activeDance.steps[_stepIndex];
    final doneSet = widget.completedSteps[_activeDance.id] ?? <int>{};
    final isStepDone = doneSet.contains(_stepIndex);

    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      appBar: AppBar(
        backgroundColor: MoviraColors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text(
          'Interactive Tutorials',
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
          // 1. Overall Learning Progress Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: MoviraColors.heroGradient,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'LEARNING PROGRESS',
                      style: TextStyle(
                        color: Color(0xFFFDE68A),
                        fontSize: 10.5,
                        letterSpacing: 1.1,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '$allDone / $allTotal Steps (${(overallPct * 100).round()}%)',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: overallPct,
                    minHeight: 8,
                    backgroundColor: Colors.white.withValues(alpha: 0.18),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFFFDE68A),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: _levels.map((lvl) {
                    final list = _dancesForLevel(lvl);
                    final dCount = _doneStepsCount(list);
                    final tCount = _totalStepsCount(list);
                    return Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(right: 6),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lvl,
                              style: const TextStyle(
                                color: Color(0xFFFDE68A),
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              '$dCount/$tCount steps',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // 2. Level Tabs: Beginner | Intermediate | Advanced
          Row(
            children: _levels.map((lvl) {
              final active = _selectedLevel == lvl;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  child: ChoiceChip(
                    label: SizedBox(
                      width: double.infinity,
                      child: Text(lvl, textAlign: TextAlign.center),
                    ),
                    selected: active,
                    onSelected: (_) => _selectLevel(lvl),
                    selectedColor: MoviraColors.royalViolet,
                    backgroundColor: MoviraColors.lavenderSoft,
                    labelStyle: TextStyle(
                      color: active ? Colors.white : MoviraColors.deepPurple,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 10),

          // 3. Dance Selector Pills in Selected Level
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: levelDances.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final d = levelDances[i];
                final active = d.id == _activeDance.id;
                final done = widget.completedSteps[d.id]?.length ?? 0;
                return InkWell(
                  onTap: () => _selectDance(d),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: active
                          ? MoviraColors.deepPurple
                          : MoviraColors.lavenderSoft,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: active
                            ? MoviraColors.deepPurple
                            : MoviraColors.borderTint,
                      ),
                    ),
                    child: Row(
                      children: [
                        Text(d.countryFlag, style: const TextStyle(fontSize: 14)),
                        const SizedBox(width: 6),
                        Text(
                          '${d.name} ($done/${d.steps.length})',
                          style: TextStyle(
                            color: active ? Colors.white : MoviraColors.deepPurple,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // 4. Active Step Visual Card (Image/Artwork + Video + Description + Practice Instructions)
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: MoviraColors.borderTint),
              boxShadow: [
                BoxShadow(
                  color: MoviraColors.deepPurple.withValues(alpha: 0.08),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Step Visual Artwork & Beat Indicator
                Container(
                  height: 190,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: _activeDance.gradientColors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(23),
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      MoviraDanceArtwork(
                        artworkKey: _activeDance.artworkKey,
                        size: 118,
                      ),
                      Positioned(
                        top: 12,
                        left: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.38),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text(
                            'Step ${_stepIndex + 1} of ${_activeDance.steps.length} · ${_activeDance.level}',
                            style: const TextStyle(
                              color: Color(0xFFFDE68A),
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 10,
                        right: 12,
                        child: InkWell(
                          onTap: () => _showStepVideoPreview(step),
                          borderRadius: BorderRadius.circular(99),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFDE68A),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.play_circle_fill_rounded,
                                  size: 15,
                                  color: MoviraColors.deepPurple,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'Watch Video',
                                  style: TextStyle(
                                    color: MoviraColors.deepPurple,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        right: 12,
                        child: InkWell(
                          onTap: _toggleBeat,
                          borderRadius: BorderRadius.circular(99),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.42),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              _beatPlaying
                                  ? '❚❚ Beat ${_beatTick + 1}/8 (${_activeDance.bpm} BPM)'
                                  : '▶ Tempo Cue (${_activeDance.bpm} BPM)',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              step.title,
                              style: const TextStyle(
                                fontFamily: 'Cinzel',
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: MoviraColors.deepPurple,
                              ),
                            ),
                          ),
                          if (_repeatCount > 0)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: MoviraColors.lavenderSoft,
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Text(
                                'Repeated ×$_repeatCount',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: MoviraColors.royalViolet,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        step.description,
                        style: const TextStyle(
                          fontSize: 13.5,
                          height: 1.45,
                          color: MoviraColors.slateMuted,
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Practice Instructions Box
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: MoviraColors.lavenderSoft,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: MoviraColors.borderTint),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'PRACTICE INSTRUCTIONS',
                              style: TextStyle(
                                fontSize: 10.5,
                                letterSpacing: 0.9,
                                fontWeight: FontWeight.w800,
                                color: MoviraColors.royalViolet,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _practiceInstruction(
                                _activeDance,
                                step,
                                _stepIndex,
                              ),
                              style: const TextStyle(
                                fontSize: 12,
                                height: 1.4,
                                color: MoviraColors.deepPurple,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Navigation & Action Buttons: Previous, Repeat, Next, Completed
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _prevStep,
                              icon: const Icon(Icons.chevron_left_rounded),
                              label: const Text('Previous'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _repeatStep,
                              icon: const Icon(Icons.replay_rounded),
                              label: const Text('Repeat'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: _nextStep,
                              icon: const Icon(Icons.chevron_right_rounded),
                              label: const Text('Next'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () => widget.onToggleStepCompleted(
                            _activeDance.id,
                            _stepIndex,
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: isStepDone
                                ? const Color(0xFF059669)
                                : MoviraColors.deepPurple,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                          ),
                          icon: Icon(
                            isStepDone
                                ? Icons.check_circle_rounded
                                : Icons.check_circle_outline_rounded,
                          ),
                          label: Text(
                            isStepDone ? 'Completed ✓' : 'Mark Step Completed',
                            style: const TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // 5. All Steps Checklist for Active Dance
          Text(
            '${_activeDance.name} Step Checklist',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: MoviraColors.deepPurple,
            ),
          ),
          const SizedBox(height: 8),
          ...List.generate(_activeDance.steps.length, (i) {
            final st = _activeDance.steps[i];
            final done = doneSet.contains(i);
            final current = i == _stepIndex;
            return InkWell(
              onTap: () => setState(() {
                _stepIndex = i;
                _repeatCount = 0;
              }),
              borderRadius: BorderRadius.circular(14),
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: current ? MoviraColors.lavenderSoft : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: current
                        ? MoviraColors.royalViolet
                        : MoviraColors.borderTint,
                  ),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 14,
                      backgroundColor: done
                          ? const Color(0xFF059669)
                          : MoviraColors.lavenderSoft,
                      child: Text(
                        done ? '✓' : '${i + 1}',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: done ? Colors.white : MoviraColors.deepPurple,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            st.title,
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: MoviraColors.deepPurple,
                            ),
                          ),
                          Text(
                            st.description,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11.5,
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
          }),
        ],
      ),
    );
  }
}
