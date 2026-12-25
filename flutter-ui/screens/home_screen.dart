import 'package:flutter/material.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

/// MOVIRA Home Dashboard:
/// - Personalized time-of-day greeting
/// - Live search bar
/// - Featured folk dances carousel (India & World)
/// - Filters by Country, State, Region, and Dance Category
/// - Smooth Grid / List view toggle with attractive cards, short descriptions, and Explore More
class MoviraHomeScreen extends StatefulWidget {
  const MoviraHomeScreen({
    super.key,
    required this.savedIds,
    required this.onToggleSave,
    required this.onOpenDance,
    required this.onOpenDiscover,
    required this.onOpenPractice,
    this.onOpenGlobalSearch,
    this.onOpenIndianDances,
    this.onOpenWorldDances,
    this.onOpenVideoLearning,
    this.onOpenTutorials,
    this.onOpenQuiz,
    this.onOpenAssistant,
    this.onOpenProgress,
    this.onOpenNotifications,
    this.onOpenCommunity,
    this.onOpenOffline,
    this.userName = 'Guest Explorer',
    this.isGuest = false,
    this.onRequestAuth,
  });

  final Set<String> savedIds;
  final ValueChanged<String> onToggleSave;
  final ValueChanged<FolkDance> onOpenDance;
  final VoidCallback onOpenDiscover;
  final ValueChanged<FolkDance> onOpenPractice;
  final VoidCallback? onOpenGlobalSearch;
  final VoidCallback? onOpenIndianDances;
  final VoidCallback? onOpenWorldDances;
  final VoidCallback? onOpenVideoLearning;
  final VoidCallback? onOpenTutorials;
  final VoidCallback? onOpenQuiz;
  final VoidCallback? onOpenAssistant;
  final VoidCallback? onOpenProgress;
  final VoidCallback? onOpenNotifications;
  final VoidCallback? onOpenCommunity;
  final VoidCallback? onOpenOffline;
  final String userName;
  final bool isGuest;
  final VoidCallback? onRequestAuth;

  @override
  State<MoviraHomeScreen> createState() => _MoviraHomeScreenState();
}

class _MoviraHomeScreenState extends State<MoviraHomeScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';
  String _country = 'All';
  String _stateFilter = 'All';
  String _region = 'All';
  String _category = 'All';
  bool _isGridView = true;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String _firstName() {
    final clean = widget.userName.trim();
    if (clean.isEmpty || widget.isGuest) return 'Explorer';
    return clean.split(RegExp(r'\s+')).first;
  }

  List<String> _options(String Function(FolkDance) pick, [Iterable<FolkDance>? source]) {
    final set = <String>{'All'};
    for (final d in (source ?? kMoviraDances)) {
      set.add(pick(d));
    }
    return set.toList();
  }

  List<FolkDance> get _filteredDances {
    final q = _query.trim().toLowerCase();
    return kMoviraDances.where((d) {
      final matchQ = q.isEmpty ||
          d.name.toLowerCase().contains(q) ||
          d.country.toLowerCase().contains(q) ||
          d.state.toLowerCase().contains(q) ||
          d.region.toLowerCase().contains(q) ||
          d.category.toLowerCase().contains(q) ||
          d.shortDescription.toLowerCase().contains(q);
      final matchC = _country == 'All' || d.country == _country;
      final matchS = _stateFilter == 'All' || d.state == _stateFilter;
      final matchR = _region == 'All' || d.region == _region;
      final matchCat = _category == 'All' || d.category == _category;
      return matchQ && matchC && matchS && matchR && matchCat;
    }).toList();
  }

  int get _activeFilterCount => [
        _country != 'All',
        _stateFilter != 'All',
        _region != 'All',
        _category != 'All',
        _query.trim().isNotEmpty,
      ].where((x) => x).length;

  void _resetFilters() {
    setState(() {
      _query = '';
      _searchCtrl.clear();
      _country = 'All';
      _stateFilter = 'All';
      _region = 'All';
      _category = 'All';
    });
  }

  @override
  Widget build(BuildContext context) {
    final featured = kMoviraDances.where((d) => d.isFeatured).toList();
    final dances = _filteredDances;
    final statesSource = _country == 'All'
        ? kMoviraDances
        : kMoviraDances.where((d) => d.country == _country);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(
          MoviraSpacing.pagePad,
          12,
          MoviraSpacing.pagePad,
          MoviraSpacing.navBottomPad,
        ),
        children: [
          // Guest CTA banner
          if (widget.isGuest)
            Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [MoviraColors.softLavender, MoviraColors.softGold],
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: MoviraColors.heritageGold.withValues(alpha: 0.45),
                ),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Guest Mode · Explore folk dances freely. Sign in to save favorites.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: widget.onRequestAuth,
                    style: FilledButton.styleFrom(
                      backgroundColor: MoviraColors.imperialViolet,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      minimumSize: Size.zero,
                    ),
                    child: const Text('Sign In', style: TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ),

          // 1. Personalized Greeting Header
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${_greeting()} · Discover Culture',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: MoviraColors.muted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Namaste, ${_firstName()}',
                      style: const TextStyle(
                        fontFamily: 'Cinzel',
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                  ],
                ),
              ),
              if (widget.onOpenGlobalSearch != null) ...[
                IconButton.filledTonal(
                  onPressed: widget.onOpenGlobalSearch,
                  tooltip: 'Global Search',
                  style: IconButton.styleFrom(
                    backgroundColor: MoviraColors.softLavender,
                    foregroundColor: MoviraColors.imperialViolet,
                  ),
                  icon: const Icon(Icons.search_rounded, size: 20),
                ),
                const SizedBox(width: 6),
              ],
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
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
                    Icon(Icons.local_fire_department_rounded,
                        size: 15, color: Color(0xFFB47800)),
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
          const SizedBox(height: 14),

          // 2. Search Bar
          TextField(
            controller: _searchCtrl,
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Search dance, country, state or category…',
              prefixIcon: const Icon(
                Icons.search_rounded,
                color: MoviraColors.imperialViolet,
              ),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded, size: 18),
                      onPressed: () => setState(() {
                        _query = '';
                        _searchCtrl.clear();
                      }),
                    )
                  : null,
              filled: true,
              fillColor: MoviraColors.surfaceTint,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: MoviraColors.lavenderBorder),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: MoviraColors.lavenderBorder),
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Dedicated Indian Folk Heritage Banner
          if (widget.onOpenIndianDances != null) ...[
            GestureDetector(
              onTap: widget.onOpenIndianDances,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2E1065), Color(0xFF6D28D9)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: MoviraColors.deepPurple.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const MoviraEmblem(size: 54),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'INDIAN FOLK HERITAGE',
                            style: TextStyle(
                              fontSize: 10.5,
                              letterSpacing: 1.1,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFFDE68A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Explore State-Wise Dances',
                            style: TextStyle(
                              fontFamily: 'Cinzel',
                              fontSize: 16.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Bhangra, Garba, Lavani, Kalbelia, Theyyam, Kummi & more',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        size: 16, color: Color(0xFFFDE68A)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],

          // Dedicated World Folk Heritage Banner
          if (widget.onOpenWorldDances != null) ...[
            GestureDetector(
              onTap: widget.onOpenWorldDances,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E1B4B), Color(0xFF5B21B6)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: MoviraColors.deepPurple.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Text('🌍', style: TextStyle(fontSize: 28)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'WORLD FOLK HERITAGE',
                            style: TextStyle(
                              fontSize: 10.5,
                              letterSpacing: 1.1,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFFDE68A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Explore Global Traditions',
                            style: TextStyle(
                              fontFamily: 'Cinzel',
                              fontSize: 16.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Flamenco, Irish, Hula, Tango, Samba, Hopak, Dragon Dance',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        size: 16, color: Color(0xFFFDE68A)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],

          // Dedicated Video Learning Studio Banner
          if (widget.onOpenVideoLearning != null) ...[
            GestureDetector(
              onTap: widget.onOpenVideoLearning,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF3B0764), Color(0xFF7C3AED)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: MoviraColors.deepPurple.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.play_circle_filled_rounded,
                        color: Color(0xFFFDE68A),
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'VIDEO LEARNING STUDIO',
                            style: TextStyle(
                              fontSize: 10.5,
                              letterSpacing: 1.1,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFFDE68A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Performances, Tutorials & Demos',
                            style: TextStyle(
                              fontFamily: 'Cinzel',
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Subtitles, speed control, bookmarks & resume watching',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        size: 16, color: Color(0xFFFDE68A)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],

          // Dedicated Interactive Dance Tutorials Banner
          if (widget.onOpenTutorials != null) ...[
            GestureDetector(
              onTap: widget.onOpenTutorials,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF22083D), Color(0xFF6D28D9)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: MoviraColors.deepPurple.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.school_rounded,
                        color: Color(0xFFFDE68A),
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'INTERACTIVE TUTORIALS',
                            style: TextStyle(
                              fontSize: 10.5,
                              letterSpacing: 1.1,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFFDE68A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Beginner, Intermediate & Advanced',
                            style: TextStyle(
                              fontFamily: 'Cinzel',
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Step images, videos, instructions & progress tracker',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        size: 16, color: Color(0xFFFDE68A)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],

          // Dedicated Folk Dance Quiz Banner
          if (widget.onOpenQuiz != null) ...[
            GestureDetector(
              onTap: widget.onOpenQuiz,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4C1D95), Color(0xFF8B5CF6)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: MoviraColors.deepPurple.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.emoji_events_rounded,
                        color: Color(0xFFFDE68A),
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'CULTURAL QUIZ CHALLENGE',
                            style: TextStyle(
                              fontSize: 10.5,
                              letterSpacing: 1.1,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFFDE68A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Folk Dance Quiz & Badges',
                            style: TextStyle(
                              fontFamily: 'Cinzel',
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'History, costumes, instruments, timers & scoreboard',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        size: 16, color: Color(0xFFFDE68A)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],

          // Dedicated AI-Powered Learning Assistant Banner
          if (widget.onOpenAssistant != null) ...[
            GestureDetector(
              onTap: widget.onOpenAssistant,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2E1065), Color(0xFF7C3AED)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: MoviraColors.deepPurple.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.auto_awesome_rounded,
                        color: Color(0xFFFDE68A),
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'AI LEARNING ASSISTANT',
                            style: TextStyle(
                              fontSize: 10.5,
                              letterSpacing: 1.1,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFFDE68A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Ask MOVIRA Cultural Guide',
                            style: TextStyle(
                              fontFamily: 'Cinzel',
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Verified history, costumes, instruments & quiz help',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        size: 16, color: Color(0xFFFDE68A)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],

          // Dedicated Learning Progress Dashboard Banner
          if (widget.onOpenProgress != null) ...[
            GestureDetector(
              onTap: widget.onOpenProgress,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E1B4B), Color(0xFF6D28D9)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: MoviraColors.deepPurple.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.bar_chart_rounded,
                        color: Color(0xFFFDE68A),
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'PROGRESS DASHBOARD',
                            style: TextStyle(
                              fontSize: 10.5,
                              letterSpacing: 1.1,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFFDE68A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Track Streaks, Stats & Mastery',
                            style: TextStyle(
                              fontFamily: 'Cinzel',
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Weekly charts, achievements & next recommendations',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        size: 16, color: Color(0xFFFDE68A)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],

          // Dedicated Notification Center Banner
          if (widget.onOpenNotifications != null) ...[
            GestureDetector(
              onTap: widget.onOpenNotifications,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF3B0764), Color(0xFF6D28D9)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: MoviraColors.deepPurple.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.notifications_active_rounded,
                        color: Color(0xFFFDE68A),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'NOTIFICATION CENTER',
                            style: TextStyle(
                              fontSize: 10.5,
                              letterSpacing: 1.1,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFFDE68A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Reminders & Cultural Events',
                            style: TextStyle(
                              fontFamily: 'Cinzel',
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Daily practice, unfinished tutorials & quiz alerts',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        size: 16, color: Color(0xFFFDE68A)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
          ],

          // Dedicated Community Banner
          if (widget.onOpenCommunity != null) ...[
            GestureDetector(
              onTap: widget.onOpenCommunity,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4C1D95), Color(0xFF7C3AED)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: MoviraColors.deepPurple.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.groups_rounded,
                        color: Color(0xFFFDE68A),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'CULTURAL COMMUNITY',
                            style: TextStyle(
                              fontSize: 10.5,
                              letterSpacing: 1.1,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFFDE68A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Share Discoveries & Posts',
                            style: TextStyle(
                              fontFamily: 'Cinzel',
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Likes, comments, guidelines, moderation & privacy',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        size: 16, color: Color(0xFFFDE68A)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
          ],

          // Dedicated Offline Learning Banner
          if (widget.onOpenOffline != null) ...[
            GestureDetector(
              onTap: widget.onOpenOffline,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF22083D), Color(0xFF5B21B6)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: MoviraColors.deepPurple.withValues(alpha: 0.18),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.offline_pin_rounded,
                        color: Color(0xFFFDE68A),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'OFFLINE LEARNING',
                            style: TextStyle(
                              fontSize: 10.5,
                              letterSpacing: 1.1,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFFDE68A),
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Downloaded Guides & Packs',
                            style: TextStyle(
                              fontFamily: 'Cinzel',
                              fontSize: 15.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Save dance articles, images & steps for offline study',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        size: 16, color: Color(0xFFFDE68A)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
          ],

          // 3. Featured Folk Dances Carousel (India & Around the World)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Featured · India & World',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: MoviraColors.deepPurple,
                ),
              ),
              TextButton(
                onPressed: widget.onOpenDiscover,
                child: const Text('Explore More →'),
              ),
            ],
          ),
          const SizedBox(height: 6),
          SizedBox(
            height: 188,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: featured.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) {
                final d = featured[i];
                return GestureDetector(
                  onTap: () => widget.onOpenDance(d),
                  child: Container(
                    width: 286,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: d.gradientColors,
                      ),
                      borderRadius: BorderRadius.circular(MoviraSpacing.heroRadius),
                      boxShadow: [
                        BoxShadow(
                          color: MoviraColors.deepPurple.withValues(alpha: 0.22),
                          blurRadius: 24,
                          offset: const Offset(0, 12),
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
                                  horizontal: 9,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(99),
                                ),
                                child: Text(
                                  '★ ${d.country} · ${d.category}',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFFFDE68A),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                d.name,
                                style: const TextStyle(
                                  fontFamily: 'Cinzel',
                                  fontSize: 21,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                d.shortDescription,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  height: 1.35,
                                  color: Colors.white.withValues(alpha: 0.88),
                                ),
                              ),
                              const Spacer(),
                              const Row(
                                children: [
                                  Text(
                                    'Explore More',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 4),
                                  Icon(Icons.arrow_forward_rounded,
                                      size: 14, color: Color(0xFFFDE68A)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 6),
                        const MoviraEmblem(size: 78),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          // 4. Organize by Country, State, Region & Dance Category
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Browse & Filter',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: MoviraColors.deepPurple,
                ),
              ),
              if (_activeFilterCount > 0)
                TextButton(
                  onPressed: _resetFilters,
                  child: Text('Reset ($_activeFilterCount)'),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _FilterDropdown(
                  label: 'Country',
                  value: _country,
                  options: _options((d) => d.country),
                  onChanged: (v) => setState(() {
                    _country = v;
                    _stateFilter = 'All';
                  }),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _FilterDropdown(
                  label: 'State',
                  value: _stateFilter,
                  options: _options((d) => d.state, statesSource),
                  onChanged: (v) => setState(() => _stateFilter = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _FilterDropdown(
                  label: 'Region',
                  value: _region,
                  options: _options((d) => d.region),
                  onChanged: (v) => setState(() => _region = v),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _FilterDropdown(
                  label: 'Category',
                  value: _category,
                  options: _options((d) => d.category),
                  onChanged: (v) => setState(() => _category = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Quick category chips
          SizedBox(
            height: 36,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _options((d) => d.category).length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final cat = _options((d) => d.category)[i];
                final active = cat == _category;
                return ChoiceChip(
                  label: Text(cat),
                  selected: active,
                  onSelected: (_) => setState(() => _category = cat),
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

          // 5. Results Header + Grid / List View Switch
          Row(
            children: [
              Expanded(
                child: Text(
                  '${dances.length} Folk Dance${dances.length == 1 ? '' : 's'}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: MoviraColors.deepPurple,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: MoviraColors.softLavender,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    _ViewToggleBtn(
                      icon: Icons.grid_view_rounded,
                      active: _isGridView,
                      onTap: () => setState(() => _isGridView = true),
                    ),
                    _ViewToggleBtn(
                      icon: Icons.view_list_rounded,
                      active: !_isGridView,
                      onTap: () => setState(() => _isGridView = false),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // 6. Empty State / Grid View / List View
          if (dances.isEmpty)
            Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: MoviraColors.surfaceTint,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: MoviraColors.lavenderBorder),
              ),
              child: Column(
                children: [
                  const MoviraEmblem(size: 56),
                  const SizedBox(height: 10),
                  const Text(
                    'No matching folk dances',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: MoviraColors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Try widening your country, state, region, or category filter.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12.5, color: MoviraColors.muted),
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: _resetFilters,
                    style: FilledButton.styleFrom(
                      backgroundColor: MoviraColors.imperialViolet,
                    ),
                    child: const Text('Reset All Filters'),
                  ),
                ],
              ),
            )
          else if (_isGridView)
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: dances.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72,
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
            )
          else
            Column(
              children: dances
                  .map(
                    (d) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _DanceListCard(
                        dance: d,
                        isSaved: widget.savedIds.contains(d.id),
                        onTap: () => widget.onOpenDance(d),
                        onSaveTap: () => widget.onToggleSave(d.id),
                      ),
                    ),
                  )
                  .toList(),
            ),
        ],
      ),
    );
  }
}

class _FilterDropdown extends StatelessWidget {
  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final safeValue = options.contains(value) ? value : 'All';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: MoviraColors.surfaceTint,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: safeValue != 'All'
              ? MoviraColors.imperialViolet
              : MoviraColors.lavenderBorder,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: safeValue,
          isExpanded: true,
          icon: const Icon(Icons.expand_more_rounded,
              size: 18, color: MoviraColors.imperialViolet),
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: MoviraColors.deepPurple,
          ),
          items: options
              .map(
                (o) => DropdownMenuItem(
                  value: o,
                  child: Text(o == 'All' ? '$label: All' : o,
                      overflow: TextOverflow.ellipsis),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }
}

class _ViewToggleBtn extends StatelessWidget {
  const _ViewToggleBtn({
    required this.icon,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
          boxShadow: active
              ? [
                  BoxShadow(
                    color: MoviraColors.deepPurple.withValues(alpha: 0.1),
                    blurRadius: 8,
                  ),
                ]
              : null,
        ),
        child: Icon(
          icon,
          size: 18,
          color: active ? MoviraColors.imperialViolet : MoviraColors.muted,
        ),
      ),
    );
  }
}

class _DanceListCard extends StatelessWidget {
  const _DanceListCard({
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
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: MoviraColors.pureWhite,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: MoviraColors.lavenderBorder),
          boxShadow: [
            BoxShadow(
              color: MoviraColors.imperialViolet.withValues(alpha: 0.06),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 82,
              height: 92,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: dance.gradientColors,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Center(child: MoviraEmblem(size: 52)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          dance.name,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: MoviraColors.deepPurple,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: onSaveTap,
                        child: Icon(
                          isSaved
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          size: 19,
                          color: isSaved
                              ? MoviraColors.heritageGold
                              : MoviraColors.muted,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '${dance.state}, ${dance.country} · ${dance.category}',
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
                      fontSize: 12,
                      color: MoviraColors.muted,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Explore More →',
                    style: TextStyle(
                      fontSize: 12,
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
