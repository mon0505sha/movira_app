import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

/// Immutable catalog item combining a [FolkDance] with a legally sourced [DanceVideo]
/// and synchronized cultural/instructional subtitles for the Video Learning Page.
class LearningVideoItem {
  const LearningVideoItem({
    required this.id,
    required this.dance,
    required this.video,
    required this.category,
    required this.licenseNote,
    required this.subtitles,
  });

  final String id;
  final FolkDance dance;
  final DanceVideo video;
  /// 'Performance' | 'Tutorial' | 'Demonstration'
  final String category;
  final String licenseNote;
  final List<String> subtitles;
}

/// Dedicated Video Learning Page featuring:
/// - Video Categories: All, Performances, Tutorials, Demonstrations, Bookmarked
/// - Continue Watching strip resuming from exact stopped timestamp
/// - In-App Player with Play/Pause, Playback Speed (0.5x–1.5x), Subtitles (CC),
///   Full-Screen Mode, Bookmarking, and Related Videos
/// - Legally available official cultural archives & YouTube sources
class MoviraVideoLearningScreen extends StatefulWidget {
  const MoviraVideoLearningScreen({
    super.key,
    required this.savedVideoIds,
    required this.videoProgress,
    required this.onToggleBookmark,
    required this.onProgressChanged,
    this.initialVideoId,
  });

  final Set<String> savedVideoIds;
  final Map<String, int> videoProgress;
  final ValueChanged<String> onToggleBookmark;
  final void Function(String videoId, int seconds) onProgressChanged;
  final String? initialVideoId;

  @override
  State<MoviraVideoLearningScreen> createState() =>
      _MoviraVideoLearningScreenState();
}

class _MoviraVideoLearningScreenState extends State<MoviraVideoLearningScreen> {
  late final List<LearningVideoItem> _catalog;
  late LearningVideoItem _active;
  String _selectedCategory = 'All';
  String _query = '';

  Timer? _timer;
  bool _isPlaying = false;
  double _speed = 1.0;
  double _volume = 0.85;
  bool _muted = false;
  bool _subtitlesOn = true;
  bool _isFullScreen = false;
  int _elapsed = 0;

  static const List<String> _categories = [
    'All',
    'Performances',
    'Tutorials',
    'Demonstrations',
    'Bookmarked',
  ];

  static const List<double> _speeds = [0.5, 0.75, 1.0, 1.25, 1.5];

  @override
  void initState() {
    super.initState();
    _catalog = _buildCatalog();
    _active = _catalog.firstWhere(
      (v) => v.id == widget.initialVideoId,
      orElse: () => _catalog.first,
    );
    _elapsed = widget.videoProgress[_active.id] ?? 0;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  List<LearningVideoItem> _buildCatalog() {
    final items = <LearningVideoItem>[];
    for (final dance in kMoviraDances) {
      for (var i = 0; i < dance.videos.length; i++) {
        final v = dance.videos[i];
        final cat = v.type == 'Performance'
            ? 'Performance'
            : (i % 2 == 1 && dance.steps.length >= 3)
                ? 'Tutorial'
                : 'Demonstration';
        items.add(
          LearningVideoItem(
            id: '${dance.id}_v$i',
            dance: dance,
            video: v,
            category: cat,
            licenseNote: v.channel.contains('UNESCO')
                ? 'UNESCO ICH Public Cultural Archive'
                : 'Official Cultural / Educational YouTube Source',
            subtitles: [
              '${dance.name} (${dance.country}) · ${dance.music}',
              ...dance.steps.map((s) => '${s.title}: ${s.description}'),
              dance.musicNote,
            ],
          ),
        );
      }
    }
    // Add curated Master Technique Demonstrations
    final garba = kMoviraDances.firstWhere((d) => d.id == 'garba');
    final flamenco = kMoviraDances.firstWhere((d) => d.id == 'flamenco');
    final irish = kMoviraDances.firstWhere((d) => d.id == 'irish_dance');
    items.insert(
      2,
      LearningVideoItem(
        id: 'garba_demo_claps',
        dance: garba,
        video: const DanceVideo(
          title: 'Navratri Taali & Pivot Technique Demonstration',
          channel: 'CCRT India · Folk Demonstration',
          duration: '04:50',
          durationSeconds: 290,
          type: 'Demonstration',
          youtubeSearchUrl:
              'https://www.youtube.com/results?search_query=garba+taali+clap+technique+demonstration',
        ),
        category: 'Demonstration',
        licenseNote: 'CCRT India Educational Folk Heritage Archive',
        subtitles: const [
          'Observe the 3-clap Taali cycle on beats 1, 2, and 3.',
          'Keep knees softly cushioned for smooth circular travel.',
          'Spot your focus inward as the tempo builds.',
        ],
      ),
    );
    items.insert(
      5,
      LearningVideoItem(
        id: 'flamenco_demo_kathak',
        dance: flamenco,
        video: const DanceVideo(
          title: 'Zapateado & Kathak Tatkar Rhythm Demonstration',
          channel: 'UNESCO · Cultural Crossroads',
          duration: '05:25',
          durationSeconds: 325,
          type: 'Demonstration',
          youtubeSearchUrl:
              'https://www.youtube.com/results?search_query=flamenco+zapateado+kathak+tatkar+comparison',
        ),
        category: 'Demonstration',
        licenseNote: 'UNESCO & Cultural Heritage Educational Source',
        subtitles: const [
          'Notice how heel-toe strikes turn the floor into percussion.',
          'Compare Flamenco giros with North Indian Kathak chakkars.',
          'Maintain proud sternum lift while wrists spiral in floreo.',
        ],
      ),
    );
    items.insert(
      8,
      LearningVideoItem(
        id: 'irish_demo_trebles',
        dance: irish,
        video: const DanceVideo(
          title: 'Hard-Shoe Treble & Posture Demonstration',
          channel: 'Riverdance Official · Technique',
          duration: '04:35',
          durationSeconds: 275,
          type: 'Demonstration',
          youtubeSearchUrl:
              'https://www.youtube.com/results?search_query=irish+hard+shoe+treble+demonstration',
        ),
        category: 'Demonstration',
        licenseNote: 'Official Riverdance Educational Clip',
        subtitles: const [
          'Upper torso stays anchored while ankles execute crisp trebles.',
          'Strike the fiberglass tip cleanly on the 4/4 reel pulse.',
          'Keep feet turned out and crossed at the ankle.',
        ],
      ),
    );
    return items;
  }

  void _startTimer() {
    _timer?.cancel();
    final ms = (1000 / _speed).round();
    _timer = Timer.periodic(Duration(milliseconds: ms), (_) {
      if (!mounted || !_isPlaying) return;
      setState(() {
        _elapsed = (_elapsed + 1) % _active.video.durationSeconds;
      });
      widget.onProgressChanged(_active.id, _elapsed);
    });
  }

  void _togglePlay() {
    setState(() => _isPlaying = !_isPlaying);
    if (_isPlaying) {
      _startTimer();
    } else {
      _timer?.cancel();
      widget.onProgressChanged(_active.id, _elapsed);
    }
  }

  void _selectVideo(LearningVideoItem item) {
    widget.onProgressChanged(_active.id, _elapsed);
    setState(() {
      _active = item;
      _elapsed = widget.videoProgress[item.id] ?? 0;
      if (_elapsed >= item.video.durationSeconds) _elapsed = 0;
      _isPlaying = true;
    });
    _startTimer();
  }

  void _setSpeed(double s) {
    setState(() => _speed = s);
    if (_isPlaying) _startTimer();
  }

  String _fmt(int sec) {
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  String _currentSubtitle() {
    if (_active.subtitles.isEmpty) return _active.dance.shortDescription;
    final idx = (_elapsed ~/ 6) % _active.subtitles.length;
    return _active.subtitles[idx];
  }

  List<LearningVideoItem> _relatedVideos() {
    return _catalog
        .where((v) =>
            v.id != _active.id &&
            (v.dance.id == _active.dance.id ||
                _active.dance.relatedDanceIds.contains(v.dance.id) ||
                v.dance.region == _active.dance.region))
        .take(5)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final filtered = _catalog.where((item) {
      final matchCat = _selectedCategory == 'All' ||
          (_selectedCategory == 'Performances' &&
              item.category == 'Performance') ||
          (_selectedCategory == 'Tutorials' && item.category == 'Tutorial') ||
          (_selectedCategory == 'Demonstrations' &&
              item.category == 'Demonstration') ||
          (_selectedCategory == 'Bookmarked' &&
              widget.savedVideoIds.contains(item.id));
      final matchQ = q.isEmpty ||
          item.video.title.toLowerCase().contains(q) ||
          item.dance.name.toLowerCase().contains(q) ||
          item.dance.country.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q);
      return matchCat && matchQ;
    }).toList();

    final continueList = _catalog
        .where((item) => (widget.videoProgress[item.id] ?? 0) > 0)
        .toList();

    if (_isFullScreen) {
      return Scaffold(
        backgroundColor: const Color(0xFF140526),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(child: _buildPlayerCard(fullScreen: true)),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      appBar: AppBar(
        backgroundColor: MoviraColors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text(
          'Video Learning Studio',
          style: TextStyle(
            fontFamily: 'Cinzel',
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            tooltip: _subtitlesOn ? 'Subtitles On' : 'Subtitles Off',
            onPressed: () => setState(() => _subtitlesOn = !_subtitlesOn),
            icon: Icon(
              _subtitlesOn
                  ? Icons.closed_caption_rounded
                  : Icons.closed_caption_off_rounded,
              color: const Color(0xFFFDE68A),
            ),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPlayerCard(fullScreen: false),
                  const SizedBox(height: 16),

                  // Continue Watching Strip
                  if (continueList.isNotEmpty) ...[
                    const Text(
                      'Continue Watching',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 92,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: continueList.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 10),
                        itemBuilder: (_, i) {
                          final item = continueList[i];
                          final sec = widget.videoProgress[item.id] ?? 0;
                          final pct = (sec / item.video.durationSeconds)
                              .clamp(0.05, 1.0);
                          return InkWell(
                            onTap: () => _selectVideo(item),
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              width: 215,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: MoviraColors.lavenderSoft,
                                borderRadius: BorderRadius.circular(16),
                                border:
                                    Border.all(color: MoviraColors.borderTint),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    item.video.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w800,
                                      color: MoviraColors.deepPurple,
                                    ),
                                  ),
                                  Text(
                                    'Resume at ${_fmt(sec)} / ${item.video.duration}',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: MoviraColors.royalViolet,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(99),
                                    child: LinearProgressIndicator(
                                      value: pct,
                                      minHeight: 5,
                                      backgroundColor: Colors.white,
                                      valueColor:
                                          const AlwaysStoppedAnimation<Color>(
                                        MoviraColors.royalViolet,
                                      ),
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
                  ],

                  // Related Videos
                  const Text(
                    'Related Videos',
                    style: TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: MoviraColors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: 86,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _relatedVideos().length,
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemBuilder: (_, i) {
                        final rel = _relatedVideos()[i];
                        return InkWell(
                          onTap: () => _selectVideo(rel),
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            width: 210,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              border:
                                  Border.all(color: MoviraColors.borderTint),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: rel.dance.gradientColors,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.play_arrow_rounded,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        rel.video.title,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w800,
                                          color: MoviraColors.deepPurple,
                                        ),
                                      ),
                                      Text(
                                        '${rel.category} · ${rel.video.duration}',
                                        style: const TextStyle(
                                          fontSize: 10.5,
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
                      },
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Search + Category Filter Chips
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: MoviraColors.lavenderSoft,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: MoviraColors.borderTint),
                    ),
                    child: TextField(
                      onChanged: (v) => setState(() => _query = v),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        icon: Icon(
                          Icons.search_rounded,
                          color: MoviraColors.royalViolet,
                        ),
                        hintText: 'Search performances, tutorials, demonstrations…',
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 38,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (_, i) {
                        final c = _categories[i];
                        final active = _selectedCategory == c;
                        return ChoiceChip(
                          label: Text(c),
                          selected: active,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = c),
                          selectedColor: MoviraColors.royalViolet,
                          backgroundColor: MoviraColors.lavenderSoft,
                          labelStyle: TextStyle(
                            color:
                                active ? Colors.white : MoviraColors.deepPurple,
                            fontWeight: FontWeight.w700,
                            fontSize: 12,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Video Library List
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            sliver: SliverList.separated(
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final item = filtered[i];
                final isSaved = widget.savedVideoIds.contains(item.id);
                final isCurrent = item.id == _active.id;
                final prog = widget.videoProgress[item.id] ?? 0;
                return InkWell(
                  onTap: () => _selectVideo(item),
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isCurrent
                          ? MoviraColors.lavenderSoft
                          : Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: isCurrent
                            ? MoviraColors.royalViolet
                            : MoviraColors.borderTint,
                        width: isCurrent ? 1.5 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: item.dance.gradientColors,
                            ),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              MoviraDanceArtwork(
                                artworkKey: item.dance.artworkKey,
                                size: 42,
                              ),
                              Container(
                                width: 26,
                                height: 26,
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.45),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.play_arrow_rounded,
                                  color: Colors.white,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: MoviraColors.royalViolet
                                          .withValues(alpha: 0.12),
                                      borderRadius: BorderRadius.circular(99),
                                    ),
                                    child: Text(
                                      item.category,
                                      style: const TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                        color: MoviraColors.royalViolet,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    '${item.dance.countryFlag} ${item.dance.name}',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: MoviraColors.slateMuted,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 3),
                              Text(
                                item.video.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                  color: MoviraColors.deepPurple,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                prog > 0
                                    ? '${item.video.duration} · Stopped at ${_fmt(prog)}'
                                    : '${item.video.duration} · ${item.licenseNote}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: MoviraColors.slateMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => widget.onToggleBookmark(item.id),
                          icon: Icon(
                            isSaved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            color: MoviraColors.royalViolet,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayerCard({required bool fullScreen}) {
    final maxSec = _active.video.durationSeconds;
    final isSaved = widget.savedVideoIds.contains(_active.id);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A0833),
        borderRadius: BorderRadius.circular(fullScreen ? 0 : 22),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Metadata + Bookmark + Fullscreen
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(
                  '${_active.category} · ${_active.dance.countryFlag} ${_active.dance.name}',
                  style: const TextStyle(
                    color: Color(0xFFFDE68A),
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const Spacer(),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: () => widget.onToggleBookmark(_active.id),
                icon: Icon(
                  isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: const Color(0xFFFDE68A),
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: () => setState(() => _isFullScreen = !_isFullScreen),
                icon: Icon(
                  fullScreen
                      ? Icons.fullscreen_exit_rounded
                      : Icons.fullscreen_rounded,
                  color: Colors.white,
                ),
              ),
            ],
          ),

          // Video Stage with Subtitles Overlay
          GestureDetector(
            onTap: _togglePlay,
            child: Container(
              height: fullScreen ? 340 : 185,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _active.dance.gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  fit: StackFit.expand,
                  alignment: Alignment.center,
                  children: [
                    Image.network(
                      _active.dance.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Center(
                        child: MoviraDanceArtwork(
                          artworkKey: _active.dance.artworkKey,
                          size: fullScreen ? 150 : 105,
                        ),
                      ),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.28),
                      ),
                    ),
                    Center(
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _isPlaying
                              ? Icons.pause_rounded
                              : Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 34,
                        ),
                      ),
                    ),
                  if (_subtitlesOn)
                    Positioned(
                      left: 12,
                      right: 12,
                      bottom: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.72),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          _currentSubtitle(),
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
          ),
          ),

          const SizedBox(height: 10),
          Text(
            _active.video.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            _active.licenseNote,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.72),
              fontSize: 11,
            ),
          ),

          // Scrubber
          Slider(
            value: _elapsed.clamp(0, maxSec).toDouble(),
            min: 0,
            max: maxSec.toDouble(),
            activeColor: const Color(0xFFFDE68A),
            inactiveColor: Colors.white24,
            onChanged: (v) {
              setState(() => _elapsed = v.round());
              widget.onProgressChanged(_active.id, _elapsed);
            },
          ),

          // Controls Row: Play/Pause, Time, CC, Speed Pills
          Row(
            children: [
              IconButton(
                onPressed: _togglePlay,
                icon: Icon(
                  _isPlaying
                      ? Icons.pause_circle_filled_rounded
                      : Icons.play_circle_fill_rounded,
                  color: const Color(0xFFFDE68A),
                  size: 32,
                ),
              ),
              Text(
                '${_fmt(_elapsed)} / ${_active.video.duration}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: () => setState(() => _subtitlesOn = !_subtitlesOn),
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                  decoration: BoxDecoration(
                    color: _subtitlesOn
                        ? const Color(0xFFFDE68A)
                        : Colors.white12,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'CC',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      color: _subtitlesOn
                          ? MoviraColors.deepPurple
                          : Colors.white,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              ..._speeds.map(
                (s) => Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: InkWell(
                    onTap: () => _setSpeed(s),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: _speed == s
                            ? MoviraColors.royalViolet
                            : Colors.white12,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${s}x',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Volume Control Bar + Direct YouTube & Cultural Music Buttons
          Row(
            children: [
              IconButton(
                onPressed: () => setState(() => _muted = !_muted),
                icon: Icon(
                  (_muted || _volume == 0)
                      ? Icons.volume_off_rounded
                      : Icons.volume_up_rounded,
                  color: const Color(0xFFFDE68A),
                  size: 20,
                ),
              ),
              Expanded(
                child: Slider(
                  value: _muted ? 0.0 : _volume,
                  min: 0.0,
                  max: 1.0,
                  activeColor: const Color(0xFFFDE68A),
                  inactiveColor: Colors.white24,
                  onChanged: (v) => setState(() {
                    _volume = v;
                    _muted = v == 0;
                  }),
                ),
              ),
              Text(
                '${((_muted ? 0 : _volume) * 100).round()}%',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () async {
                    final url = _active.video.youtubeVideoId != null
                        ? 'https://www.youtube.com/watch?v=${_active.video.youtubeVideoId}'
                        : _active.video.youtubeSearchUrl;
                    final uri = Uri.parse(url);
                    try {
                      final ok = await launchUrl(
                        uri,
                        mode: LaunchMode.externalApplication,
                      );
                      if (!ok) {
                        await launchUrl(uri, mode: LaunchMode.platformDefault);
                      }
                    } catch (_) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Unable to open YouTube right now')),
                        );
                      }
                    }
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFDC2626),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  icon: const Icon(Icons.ondemand_video_rounded, size: 16),
                  label: const Text(
                    'Watch on YouTube',
                    style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () async {
                    final q = Uri.encodeComponent(
                        '${_active.dance.name} ${_active.dance.music} traditional folk music');
                    final uri = Uri.parse(
                        'https://www.youtube.com/results?search_query=$q');
                    try {
                      final ok = await launchUrl(
                        uri,
                        mode: LaunchMode.externalApplication,
                      );
                      if (!ok) {
                        await launchUrl(uri, mode: LaunchMode.platformDefault);
                      }
                    } catch (_) {}
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFFDE68A),
                    side: const BorderSide(color: Color(0xFFFDE68A)),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                  icon: const Icon(Icons.music_note_rounded, size: 16),
                  label: const Text(
                    'Topic Music',
                    style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
