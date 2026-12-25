import 'package:flutter/material.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

/// Dedicated Indian Folk Dances Section organized State-by-State:
/// Includes Bhangra, Garba, Ghoomar, Lavani, Bihu, Dandiya Raas, Kalbelia,
/// Theyyam, Karagattam, Kummi, Kolattam, Chhau, Rouf, Dollu Kunitha & Fugdi.
class MoviraIndianDancesScreen extends StatefulWidget {
  const MoviraIndianDancesScreen({
    super.key,
    required this.savedIds,
    required this.onToggleSave,
    required this.onOpenDance,
  });

  final Set<String> savedIds;
  final ValueChanged<String> onToggleSave;
  final ValueChanged<FolkDance> onOpenDance;

  @override
  State<MoviraIndianDancesScreen> createState() =>
      _MoviraIndianDancesScreenState();
}

class _MoviraIndianDancesScreenState extends State<MoviraIndianDancesScreen> {
  String _selectedState = 'All';
  String _query = '';

  static const Map<String, String> _stateTaglines = {
    'Gujarat': 'Navratri Circles & Sparkling Dandiya Sticks',
    'Punjab': 'Vaisakhi Harvest & Booming Dhol Beats',
    'Rajasthan': 'Royal Pirouettes & Thar Desert Nomads',
    'Maharashtra': 'Lavani Rhythm & Nine-Yard Nauvari Grace',
    'Tamil Nadu': 'Sangam Circle Claps, Sticks & Temple Balance',
    'Kerala': 'Sacred Malabar Rituals & Lamp-Lit Harmony',
    'Assam': 'Brahmaputra Springtime & Pepa Horn Melodies',
    'West Bengal': 'UNESCO Martial Masks & Epic Storytelling',
    'Jammu & Kashmir': 'Alpine Spring Blossoms & Choral Grace',
    'Karnataka': 'Dasara Drum Ensembles & Martial Formations',
    'Goa': 'Konkan Coastal Spins & Festive Folk Chorus',
  };

  List<FolkDance> get _indianDances =>
      kMoviraDances.where((d) => d.country == 'India').toList();

  @override
  Widget build(BuildContext context) {
    final allIndia = _indianDances;
    final states = ['All', ...{for (final d in allIndia) d.state}];
    final q = _query.trim().toLowerCase();

    final filtered = allIndia.where((d) {
      final matchS = _selectedState == 'All' || d.state == _selectedState;
      final matchQ = q.isEmpty ||
          d.name.toLowerCase().contains(q) ||
          d.state.toLowerCase().contains(q) ||
          d.culture.toLowerCase().contains(q) ||
          d.costume.toLowerCase().contains(q) ||
          d.music.toLowerCase().contains(q);
      return matchS && matchQ;
    }).toList();

    final grouped = <String, List<FolkDance>>{};
    for (final d in filtered) {
      grouped.putIfAbsent(d.state, () => []).add(d);
    }

    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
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
                              '${allIndia.length} Traditions · ${states.length - 1} States',
                              style: const TextStyle(
                                color: Color(0xFFFDE68A),
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Indian Folk Dances',
                            style: TextStyle(
                              fontFamily: 'Cinzel',
                              fontSize: 23,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Organized state-wise with history, costumes & videos',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const MoviraEmblem(size: 76),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Quick Search within Indian Dances
                  TextField(
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText: 'Search Garba, Lavani, Kalbelia, Kerala…',
                      prefixIcon: const Icon(
                        Icons.search_rounded,
                        color: MoviraColors.imperialViolet,
                      ),
                      filled: true,
                      fillColor: MoviraColors.surfaceTint,
                      contentPadding: const EdgeInsets.symmetric(vertical: 11),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide:
                            const BorderSide(color: MoviraColors.lavenderBorder),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide:
                            const BorderSide(color: MoviraColors.lavenderBorder),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // State Filter Chips
                  SizedBox(
                    height: 38,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: states.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 7),
                      itemBuilder: (_, i) {
                        final s = states[i];
                        final active = s == _selectedState;
                        return ChoiceChip(
                          label: Text(s == 'All' ? 'All States' : s),
                          selected: active,
                          onSelected: (_) => setState(() => _selectedState = s),
                          selectedColor: MoviraColors.deepPurple,
                          backgroundColor: MoviraColors.pureWhite,
                          labelStyle: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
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

                  // State-Wise Grouped Sections
                  if (grouped.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 36),
                        child: Text(
                          'No Indian folk dances match that search.',
                          style: TextStyle(color: MoviraColors.muted),
                        ),
                      ),
                    )
                  else
                    ...grouped.entries.map((entry) {
                      final st = entry.key;
                      final list = entry.value;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 4,
                                  height: 22,
                                  decoration: BoxDecoration(
                                    color: MoviraColors.heritageGold,
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                ),
                                const SizedBox(width: 9),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        st,
                                        style: const TextStyle(
                                          fontFamily: 'Cinzel',
                                          fontSize: 17,
                                          fontWeight: FontWeight.w700,
                                          color: MoviraColors.deepPurple,
                                        ),
                                      ),
                                      if (_stateTaglines[st] != null)
                                        Text(
                                          _stateTaglines[st]!,
                                          style: const TextStyle(
                                            fontSize: 11.5,
                                            color: MoviraColors.muted,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: MoviraColors.softLavender,
                                    borderRadius: BorderRadius.circular(99),
                                  ),
                                  child: Text(
                                    '${list.length}',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w800,
                                      color: MoviraColors.imperialViolet,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            ...list.map(
                              (d) => _IndianDanceStateCard(
                                dance: d,
                                isSaved: widget.savedIds.contains(d.id),
                                onTap: () => widget.onOpenDance(d),
                                onSave: () => widget.onToggleSave(d.id),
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
    );
  }
}

class _IndianDanceStateCard extends StatelessWidget {
  const _IndianDanceStateCard({
    required this.dance,
    required this.isSaved,
    required this.onTap,
    required this.onSave,
  });

  final FolkDance dance;
  final bool isSaved;
  final VoidCallback onTap;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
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
              width: 84,
              height: 98,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: dance.gradientColors,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const MoviraEmblem(size: 52),
                  Positioned(
                    bottom: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.48),
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        '▶ ${dance.videos.length} vids',
                        style: const TextStyle(
                          color: Color(0xFFFDE68A),
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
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
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            color: MoviraColors.deepPurple,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: onSave,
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
                    '${dance.culture} · ${dance.category}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
                    'History, Costumes & Videos →',
                    style: TextStyle(
                      fontSize: 11.5,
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
