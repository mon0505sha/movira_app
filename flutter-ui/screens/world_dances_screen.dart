import 'package:flutter/material.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

/// Dedicated World Folk Dances Section organized by Country & Region:
/// Features Flamenco, Irish Dance, Hula, Argentine Tango, Samba, Dragon Dance,
/// Ukrainian Hopak, Māori Haka, Dabke, Kpanlogo, Bon Odori, Jarabe Tapatío & Ceilidh,
/// complete with Country Flags, Origins, Cultural Context & Kathak Cultural Bridges.
class MoviraWorldDancesScreen extends StatefulWidget {
  const MoviraWorldDancesScreen({
    super.key,
    required this.savedIds,
    required this.onToggleSave,
    required this.onOpenDance,
  });

  final Set<String> savedIds;
  final ValueChanged<String> onToggleSave;
  final ValueChanged<FolkDance> onOpenDance;

  @override
  State<MoviraWorldDancesScreen> createState() =>
      _MoviraWorldDancesScreenState();
}

class _MoviraWorldDancesScreenState extends State<MoviraWorldDancesScreen> {
  String _selectedRegion = 'All';
  String _query = '';
  bool _showKathakBridge = true;

  static const List<String> _regionFilters = [
    'All',
    'Europe',
    'Americas',
    'Asia-Pacific',
    'Africa & Levant',
  ];

  bool _matchesRegion(FolkDance d, String regionFilter) {
    if (regionFilter == 'All') return true;
    switch (regionFilter) {
      case 'Europe':
        return d.region == 'Europe';
      case 'Americas':
        return d.region == 'South America' || d.region == 'North America';
      case 'Asia-Pacific':
        return d.region == 'East Asia' || d.region == 'Oceania';
      case 'Africa & Levant':
        return d.region == 'West Africa' || d.region == 'Middle East';
      default:
        return true;
    }
  }

  List<FolkDance> get _worldDances =>
      kMoviraDances.where((d) => d.country != 'India').toList();

  @override
  Widget build(BuildContext context) {
    final allWorld = _worldDances;
    final countries = {for (final d in allWorld) d.country};
    final q = _query.trim().toLowerCase();

    final filtered = allWorld.where((d) {
      final matchR = _matchesRegion(d, _selectedRegion);
      final matchQ = q.isEmpty ||
          d.name.toLowerCase().contains(q) ||
          d.country.toLowerCase().contains(q) ||
          d.origin.toLowerCase().contains(q) ||
          d.culture.toLowerCase().contains(q) ||
          d.costume.toLowerCase().contains(q) ||
          d.music.toLowerCase().contains(q) ||
          (d.kathakComparison?.toLowerCase().contains(q) ?? false);
      return matchR && matchQ;
    }).toList();

    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 204,
            pinned: true,
            backgroundColor: MoviraColors.deepPurple,
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(gradient: MoviraColors.heroGradient),
                padding: EdgeInsets.fromLTRB(
                  20,
                  MediaQuery.of(context).padding.top + 48,
                  20,
                  18,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              '${allWorld.length} Traditions · ${countries.length} Countries',
                              style: const TextStyle(
                                color: Color(0xFFFDE68A),
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'World Folk Dances',
                            style: TextStyle(
                              fontFamily: 'Cinzel',
                              fontSize: 23,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Country flags, origins, cultural heritage & Kathak bridges',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    const MoviraEmblem(size: 58),
                  ],
                ),
              ),
            ),
          ),

          // Search + Region Chips + Kathak Cultural Bridges
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: MoviraColors.lavenderSoft,
                      borderRadius: BorderRadius.circular(18),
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
                        hintText: 'Search Flamenco, Irish, Hula, Tango, Hopak, Dragon…',
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 38,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _regionFilters.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (_, i) {
                        final r = _regionFilters[i];
                        final active = _selectedRegion == r;
                        return ChoiceChip(
                          label: Text(r == 'All' ? 'All Continents' : r),
                          selected: active,
                          onSelected: (_) => setState(() => _selectedRegion = r),
                          selectedColor: MoviraColors.royalViolet,
                          backgroundColor: MoviraColors.lavenderSoft,
                          labelStyle: TextStyle(
                            color: active ? Colors.white : MoviraColors.deepPurple,
                            fontWeight: FontWeight.w700,
                            fontSize: 12.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(99),
                            side: BorderSide(
                              color: active
                                  ? MoviraColors.royalViolet
                                  : MoviraColors.borderTint,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Kathak-Inspired Cultural Comparisons Card
                  Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFF5F3FF), Color(0xFFFAF5FF)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: MoviraColors.borderTint),
                    ),
                    child: Column(
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () => setState(
                            () => _showKathakBridge = !_showKathakBridge,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                            child: Row(
                              children: [
                                Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    color: MoviraColors.royalViolet,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.auto_awesome_rounded,
                                    color: Color(0xFFFDE68A),
                                    size: 18,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                const Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'KATHAK CULTURAL BRIDGES',
                                        style: TextStyle(
                                          fontSize: 10,
                                          letterSpacing: 1.0,
                                          fontWeight: FontWeight.w800,
                                          color: MoviraColors.royalViolet,
                                        ),
                                      ),
                                      Text(
                                        'How Indian Classical Rhythm Echoes Worldwide',
                                        style: TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w800,
                                          color: MoviraColors.deepPurple,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  _showKathakBridge
                                      ? Icons.keyboard_arrow_up_rounded
                                      : Icons.keyboard_arrow_down_rounded,
                                  color: MoviraColors.royalViolet,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (_showKathakBridge)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                            child: Column(
                              children: const [
                                _KathakBridgeRow(
                                  flag: '🇪🇸',
                                  pair: 'Kathak Tatkar ↔ Flamenco Zapateado',
                                  note:
                                      'Shared Romani-Andalusian lineage turns feet into percussion, with Kathak chakkars echoed in Flamenco giros.',
                                ),
                                SizedBox(height: 8),
                                _KathakBridgeRow(
                                  flag: '🇮🇪',
                                  pair: 'Ghungroo Precision ↔ Irish Hard-Shoe Trebles',
                                  note:
                                      'Rapid heel-toe rhythmic subdivisions lock tightly with acoustic fiddle and bodhrán cycles.',
                                ),
                                SizedBox(height: 8),
                                _KathakBridgeRow(
                                  flag: '🇺🇸',
                                  pair: 'Kathak Mudras & Abhinaya ↔ Hawaiian Hula Lima',
                                  note:
                                      'Both traditions encode poetry, nature, and ancestral stories through expressive hand gestures.',
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (filtered.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Padding(
                  padding: EdgeInsets.all(28),
                  child: Text(
                    'No world folk dances match this filter. Try All Continents.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: MoviraColors.slateMuted),
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
              sliver: SliverList.separated(
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, i) => _WorldDanceCard(
                  dance: filtered[i],
                  isSaved: widget.savedIds.contains(filtered[i].id),
                  onToggleSave: () => widget.onToggleSave(filtered[i].id),
                  onTap: () => widget.onOpenDance(filtered[i]),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _KathakBridgeRow extends StatelessWidget {
  const _KathakBridgeRow({
    required this.flag,
    required this.pair,
    required this.note,
  });

  final String flag;
  final String pair;
  final String note;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: MoviraColors.borderTint),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(flag, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pair,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: MoviraColors.deepPurple,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  note,
                  style: const TextStyle(
                    fontSize: 11.5,
                    height: 1.35,
                    color: MoviraColors.slateMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WorldDanceCard extends StatelessWidget {
  const _WorldDanceCard({
    required this.dance,
    required this.isSaved,
    required this.onToggleSave,
    required this.onTap,
  });

  final FolkDance dance;
  final bool isSaved;
  final VoidCallback onToggleSave;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: MoviraColors.borderTint),
          boxShadow: [
            BoxShadow(
              color: MoviraColors.deepPurple.withValues(alpha: 0.05),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 82,
                  height: 92,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: dance.gradientColors,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      MoviraDanceArtwork(
                        artworkKey: dance.artworkKey,
                        size: 56,
                      ),
                      Positioned(
                        top: 6,
                        left: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.35),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            dance.countryFlag,
                            style: const TextStyle(fontSize: 14),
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
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              dance.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: MoviraColors.deepPurple,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: onToggleSave,
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: isSaved
                                    ? MoviraColors.royalViolet
                                    : MoviraColors.lavenderSoft,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                isSaved
                                    ? Icons.bookmark_rounded
                                    : Icons.bookmark_border_rounded,
                                size: 16,
                                color: isSaved
                                    ? Colors.white
                                    : MoviraColors.royalViolet,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${dance.countryFlag} ${dance.country} · ${dance.origin}',
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: MoviraColors.royalViolet,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        dance.shortDescription,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.35,
                          color: MoviraColors.slateMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (dance.kathakComparison != null) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: MoviraColors.lavenderSoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.compare_arrows_rounded,
                      size: 15,
                      color: MoviraColors.royalViolet,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        dance.kathakComparison!,
                        style: const TextStyle(
                          fontSize: 11,
                          height: 1.35,
                          color: MoviraColors.deepPurple,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 10),
            Row(
              children: [
                _InfoPill(
                  icon: Icons.public_rounded,
                  label: dance.region,
                ),
                const SizedBox(width: 6),
                _InfoPill(
                  icon: Icons.play_circle_outline_rounded,
                  label: '${dance.videos.length} Videos',
                ),
                const Spacer(),
                const Text(
                  'Origin & Videos →',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: MoviraColors.royalViolet,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: MoviraColors.lavenderSoft,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: MoviraColors.royalViolet),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: MoviraColors.deepPurple,
            ),
          ),
        ],
      ),
    );
  }
}
