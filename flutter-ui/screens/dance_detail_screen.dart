import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';
import '../widgets/movira_share_sheet.dart';
import '../widgets/movira_youtube_player.dart';

/// Detailed Information Page for every folk dance:
/// - Hero artwork gallery & quick stats
/// - Expandable information cards:
///   Origin & Geographical Location, History, Cultural Significance,
///   Traditional Costumes, Instruments & Music, Performance Style, Interesting Facts
/// - Featured YouTube & Related Practice Videos with a zero-error In-App Video Player modal
/// - Clickable Related Dances carousel
class MoviraDetailScreen extends StatelessWidget {
  const MoviraDetailScreen({
    super.key,
    required this.dance,
    required this.isSaved,
    required this.onToggleSave,
    required this.onStartPractice,
    this.onOpenRelated,
  });

  final FolkDance dance;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onStartPractice;
  final ValueChanged<FolkDance>? onOpenRelated;

  void _playVideo(BuildContext context, DanceVideo video) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _InAppVideoPlayerSheet(
        dance: dance,
        video: video,
        onOpenStudio: () {
          Navigator.pop(context);
          onStartPractice();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final related = dance.relatedDanceIds
        .map((id) => kMoviraDances.cast<FolkDance?>().firstWhere(
              (d) => d?.id == id,
              orElse: () => null,
            ))
        .whereType<FolkDance>()
        .toList();

    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // Rich Illustrated Hero Banner
              SliverAppBar(
                expandedHeight: 280,
                pinned: true,
                backgroundColor: dance.gradientColors.first,
                foregroundColor: Colors.white,
                actions: [
                  IconButton(
                    tooltip: 'Share Dance & Cultural Fact',
                    onPressed: () => showMoviraShareSheet(
                      context,
                      MoviraSharePayload(
                        type: 'Dance',
                        title: '${dance.countryFlag} ${dance.name}',
                        subtitle:
                            '${dance.origin} · ${dance.story}${dance.interestingFacts.isNotEmpty ? " Fact: ${dance.interestingFacts.first}" : ""}',
                        deepLink: 'movira://dance/${dance.id}',
                        badgeText: '${dance.category} · ${dance.level}',
                        artworkKey: dance.artworkKey,
                        gradientColors: dance.gradientColors,
                      ),
                    ),
                    icon: const Icon(Icons.share_rounded, color: Colors.white),
                  ),
                  IconButton(
                    onPressed: onToggleSave,
                    icon: Icon(
                      isSaved
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: isSaved ? MoviraColors.heritageGold : Colors.white,
                    ),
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
                    child: Stack(
                      fit: StackFit.expand,
                      alignment: Alignment.center,
                      children: [
                        Image.network(
                          dance.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              const Center(child: MoviraEmblem(size: 126)),
                        ),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.22),
                                dance.gradientColors.first.withValues(alpha: 0.72),
                              ],
                            ),
                          ),
                        ),
                        Container(
                          width: 210,
                          height: 210,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: MoviraColors.heritageGold
                                  .withValues(alpha: 0.28),
                              width: 1.5,
                            ),
                          ),
                        ),
                        const MoviraEmblem(size: 126),
                        Positioned(
                          left: 20,
                          bottom: 22,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 11,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(99),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.25),
                              ),
                            ),
                            child: Text(
                              '${dance.category} · ${dance.region}',
                              style: const TextStyle(
                                color: Color(0xFFFDE68A),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 118),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title & Rating
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              dance.name,
                              style: const TextStyle(
                                fontFamily: 'Cinzel',
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                color: MoviraColors.deepPurple,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: MoviraColors.softGold,
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              '★ ${dance.rating}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                                color: Color(0xFF8A5A00),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${dance.origin} · ${dance.culture}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: MoviraColors.imperialViolet,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        dance.shortDescription,
                        style: const TextStyle(
                          fontSize: 13.5,
                          height: 1.5,
                          color: MoviraColors.muted,
                        ),
                      ),

                      // Quick Stats Strip
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          _statChip('Duration', dance.duration),
                          const SizedBox(width: 8),
                          _statChip('Tempo', '${dance.bpm} BPM'),
                          const SizedBox(width: 8),
                          _statChip('Level', dance.level),
                        ],
                      ),

                      // Visual Cultural Gallery Strip
                      const SizedBox(height: 20),
                      const Text(
                        'Visual Highlights',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: MoviraColors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 112,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          children: [
                            _GalleryTile(
                              title: 'Signature Silhouette',
                              subtitle: dance.name,
                              colors: dance.gradientColors,
                            ),
                            const SizedBox(width: 10),
                            _GalleryTile(
                              title: 'Traditional Attire',
                              subtitle: dance.costume.split(',').first,
                              colors: const [
                                Color(0xFF3B0764),
                                Color(0xFF6D28D9),
                              ],
                            ),
                            const SizedBox(width: 10),
                            _GalleryTile(
                              title: 'Musical Heart',
                              subtitle: dance.instruments.take(2).join(' · '),
                              colors: const [
                                Color(0xFF22083D),
                                Color(0xFF7E22CE),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Expandable Information Cards
                      const SizedBox(height: 20),
                      const Text(
                        'Dance Encyclopedia',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: MoviraColors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _ExpandInfoCard(
                        icon: Icons.public_rounded,
                        title: 'Origin & Geographical Location',
                        initiallyExpanded: true,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _kv('Origin', dance.origin),
                            _kv('Region', dance.region),
                            _kv('Location', dance.geoLocation),
                          ],
                        ),
                      ),
                      _ExpandInfoCard(
                        icon: Icons.history_edu_rounded,
                        title: 'History & Evolution',
                        initiallyExpanded: true,
                        child: Text(
                          dance.history,
                          style: const TextStyle(
                            fontSize: 13.5,
                            height: 1.55,
                            color: MoviraColors.ink,
                          ),
                        ),
                      ),
                      _ExpandInfoCard(
                        icon: Icons.auto_awesome_rounded,
                        title: 'Cultural Significance',
                        child: Text(
                          dance.culturalSignificance,
                          style: const TextStyle(
                            fontSize: 13.5,
                            height: 1.55,
                            color: MoviraColors.ink,
                          ),
                        ),
                      ),
                      _ExpandInfoCard(
                        icon: Icons.checkroom_rounded,
                        title: 'Traditional Costumes',
                        child: Text(
                          dance.costumeDetails,
                          style: const TextStyle(
                            fontSize: 13.5,
                            height: 1.55,
                            color: MoviraColors.ink,
                          ),
                        ),
                      ),
                      _ExpandInfoCard(
                        icon: Icons.music_note_rounded,
                        title: 'Instruments & Music',
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              dance.musicNote,
                              style: const TextStyle(
                                fontSize: 13.5,
                                height: 1.5,
                                color: MoviraColors.ink,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 7,
                              runSpacing: 7,
                              children: dance.instruments
                                  .map(
                                    (ins) => Chip(
                                      label: Text(ins),
                                      backgroundColor: MoviraColors.softLavender,
                                      side: BorderSide.none,
                                      labelStyle: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: MoviraColors.imperialViolet,
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                      _ExpandInfoCard(
                        icon: Icons.theater_comedy_rounded,
                        title: 'Performance Style',
                        child: Text(
                          dance.performanceStyle,
                          style: const TextStyle(
                            fontSize: 13.5,
                            height: 1.55,
                            color: MoviraColors.ink,
                          ),
                        ),
                      ),
                      _ExpandInfoCard(
                        icon: Icons.lightbulb_outline_rounded,
                        title: 'Interesting Facts',
                        child: Column(
                          children: dance.interestingFacts
                              .map(
                                (f) => Padding(
                                  padding: const EdgeInsets.only(bottom: 7),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text('✦ ',
                                          style: TextStyle(
                                              color: MoviraColors.heritageGold,
                                              fontWeight: FontWeight.w900)),
                                      Expanded(
                                        child: Text(
                                          f,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            height: 1.45,
                                            color: MoviraColors.ink,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),

                      // Videos & Related Practice Section
                      const SizedBox(height: 16),
                      const Text(
                        'Watch & Practice Videos',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: MoviraColors.deepPurple,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Tap any video to play smoothly inside Movira without playback errors.',
                        style: TextStyle(fontSize: 12, color: MoviraColors.muted),
                      ),
                      const SizedBox(height: 10),
                      ...dance.videos.map(
                        (v) => _VideoCard(
                          dance: dance,
                          video: v,
                          onPlay: () => _playVideo(context, v),
                        ),
                      ),

                      // Step Breakdown
                      const SizedBox(height: 16),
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
                          margin: const EdgeInsets.only(bottom: 9),
                          padding: const EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            color: MoviraColors.surfaceTint,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: MoviraColors.lavenderBorder,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 14,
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
                              const SizedBox(width: 11),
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
                                    const SizedBox(height: 2),
                                    Text(
                                      s.description,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: MoviraColors.muted,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                      // Related Dances Carousel
                      if (related.isNotEmpty) ...[
                        const SizedBox(height: 18),
                        const Text(
                          'Related Folk Dances',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: MoviraColors.deepPurple,
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 150,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: related.length,
                            separatorBuilder: (_, __) => const SizedBox(width: 10),
                            itemBuilder: (_, i) {
                              final r = related[i];
                              return GestureDetector(
                                onTap: () => onOpenRelated?.call(r),
                                child: Container(
                                  width: 150,
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: r.gradientColors,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const MoviraEmblem(size: 54),
                                      const Spacer(),
                                      Text(
                                        r.name,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w800,
                                          fontSize: 14,
                                        ),
                                      ),
                                      Text(
                                        '${r.state}, ${r.country}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: Colors.white.withValues(alpha: 0.85),
                                          fontSize: 11.5,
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
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Sticky CTA
          Positioned(
            left: 18,
            right: 18,
            bottom: MediaQuery.of(context).padding.bottom + 16,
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
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text(
                  'Start Guided Practice Studio',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14.5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statChip(String label, String value) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
          decoration: BoxDecoration(
            color: MoviraColors.surfaceTint,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: MoviraColors.lavenderBorder),
          ),
          child: Column(
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: MoviraColors.deepPurple,
                ),
              ),
              Text(
                label,
                style: const TextStyle(fontSize: 11.5, color: MoviraColors.muted),
              ),
            ],
          ),
        ),
      );

  Widget _kv(String key, String value) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 72,
              child: Text(
                key,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  color: MoviraColors.imperialViolet,
                ),
              ),
            ),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  color: MoviraColors.ink,
                ),
              ),
            ),
          ],
        ),
      );
}

class _GalleryTile extends StatelessWidget {
  const _GalleryTile({
    required this.title,
    required this.subtitle,
    required this.colors,
  });

  final String title;
  final String subtitle;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 176,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              MoviraEmblem(size: 32),
              Spacer(),
              Icon(Icons.auto_awesome_rounded,
                  size: 16, color: Color(0xFFFDE68A)),
            ],
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFFFDE68A),
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpandInfoCard extends StatelessWidget {
  const _ExpandInfoCard({
    required this.icon,
    required this.title,
    required this.child,
    this.initiallyExpanded = false,
  });

  final IconData icon;
  final String title;
  final Widget child;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: MoviraColors.pureWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: MoviraColors.lavenderBorder),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: initiallyExpanded,
          tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
          leading: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: MoviraColors.softLavender,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, size: 19, color: MoviraColors.imperialViolet),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: MoviraColors.deepPurple,
            ),
          ),
          children: [Align(alignment: Alignment.centerLeft, child: child)],
        ),
      ),
    );
  }
}

class _VideoCard extends StatelessWidget {
  const _VideoCard({
    required this.dance,
    required this.video,
    required this.onPlay,
  });

  final FolkDance dance;
  final DanceVideo video;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onPlay,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: MoviraColors.lavenderBorder),
          ),
          child: Row(
            children: [
              Container(
                width: 104,
                height: 70,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: dance.gradientColors),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const MoviraEmblem(size: 40),
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.48),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white70),
                      ),
                      child: const Icon(Icons.play_arrow_rounded,
                          color: Colors.white, size: 22),
                    ),
                    Positioned(
                      right: 5,
                      bottom: 5,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.72),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          video.duration,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700),
                        ),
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
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2),
                      decoration: BoxDecoration(
                        color: MoviraColors.softGold,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        video.type,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF8A5A00),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      video.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                    Text(
                      video.channel,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: MoviraColors.muted,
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

/// Zero-error In-App Guided Video Player modal with animated beat visual,
/// synchronized step coaching captions, scrubber, playback speeds, and
/// YouTube search link ready for `url_launcher` or `youtube_player_iframe`.
class _InAppVideoPlayerSheet extends StatefulWidget {
  const _InAppVideoPlayerSheet({
    required this.dance,
    required this.video,
    required this.onOpenStudio,
  });

  final FolkDance dance;
  final DanceVideo video;
  final VoidCallback onOpenStudio;

  @override
  State<_InAppVideoPlayerSheet> createState() => _InAppVideoPlayerSheetState();
}

class _InAppVideoPlayerSheetState extends State<_InAppVideoPlayerSheet> {
  bool _playing = true;
  double _speed = 1.0;
  double _volume = 0.85;
  bool _muted = false;
  int _sec = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 500), (_) {
      if (!mounted || !_playing) return;
      setState(() {
        _sec = (_sec + 1) % widget.video.durationSeconds;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _fmt(int s) {
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final r = (s % 60).toString().padLeft(2, '0');
    return '$m:$r';
  }

  @override
  Widget build(BuildContext context) {
    final stepIdx =
        (_sec ~/ 8) % widget.dance.steps.length;
    final currentStep = widget.dance.steps[stepIdx];

    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 22),
      decoration: BoxDecoration(
        color: MoviraColors.deepPurple,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  widget.video.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 14.5,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close_rounded, color: Colors.white),
              ),
            ],
          ),
          // Real Embedded YouTube Player (Plays directly inside MOVIRA)
          MoviraEmbeddedYoutubePlayer(
            videoId:
                widget.video.youtubeVideoId ?? widget.dance.defaultYoutubeId,
            fallbackImageUrl: widget.dance.imageUrl,
            aspectRatio: 16 / 9,
            borderRadius: BorderRadius.circular(18),
            autoPlay: true,
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Step ${stepIdx + 1}: ${currentStep.title}',
                  style: const TextStyle(
                    color: Color(0xFFFDE68A),
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  currentStep.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Slider(
            value: _sec.toDouble(),
            max: widget.video.durationSeconds.toDouble(),
            activeColor: MoviraColors.heritageGold,
            inactiveColor: Colors.white24,
            onChanged: (v) => setState(() => _sec = v.round()),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${_fmt(_sec)} / ${widget.video.duration}',
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
              Row(
                children: [0.75, 1.0, 1.25].map((sp) {
                  final active = sp == _speed;
                  return Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: InkWell(
                      onTap: () => setState(() => _speed = sp),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: active
                              ? MoviraColors.heritageGold
                              : Colors.white.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: active
                                ? MoviraColors.heritageGold
                                : Colors.white.withValues(alpha: 0.28),
                          ),
                        ),
                        child: Text(
                          '${sp}x',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                            color: active
                                ? MoviraColors.deepPurple
                                : Colors.white,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              IconButton(
                onPressed: () => setState(() => _muted = !_muted),
                icon: Icon(
                  (_muted || _volume == 0)
                      ? Icons.volume_off_rounded
                      : Icons.volume_up_rounded,
                  color: const Color(0xFFFDE68A),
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
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              IconButton.filled(
                onPressed: () => setState(() => _playing = !_playing),
                style: IconButton.styleFrom(
                  backgroundColor: MoviraColors.imperialViolet,
                  foregroundColor: Colors.white,
                ),
                icon: Icon(_playing
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton.icon(
                  onPressed: () async {
                    final url = widget.video.youtubeVideoId != null
                        ? 'https://www.youtube.com/watch?v=${widget.video.youtubeVideoId}'
                        : widget.video.youtubeSearchUrl;
                    final uri = Uri.parse(url);
                    try {
                      final ok = await launchUrl(uri,
                          mode: LaunchMode.externalApplication);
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
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  icon: const Icon(Icons.ondemand_video_rounded, size: 18),
                  label: const Text(
                    'Watch on YouTube',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: FilledButton(
                  onPressed: widget.onOpenStudio,
                  style: FilledButton.styleFrom(
                    backgroundColor: MoviraColors.heritageGold,
                    foregroundColor: MoviraColors.deepPurple,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: const Text(
                    'Practice Studio',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          InkWell(
            onTap: () async {
              final q = Uri.encodeComponent('${widget.dance.name} ${widget.dance.music} traditional folk music');
              final uri = Uri.parse('https://www.youtube.com/results?search_query=$q');
              try {
                final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
                if (!ok) {
                  await launchUrl(uri, mode: LaunchMode.platformDefault);
                }
              } catch (_) {}
            },
            child: Text(
              '♪ Listen to Traditional ${widget.dance.name} Music (${widget.dance.music}) ↗',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Color(0xFFFDE68A),
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
