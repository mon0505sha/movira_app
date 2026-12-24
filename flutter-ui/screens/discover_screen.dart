import 'package:flutter/material.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

/// MOVIRA Explore Page:
/// - Fast, relevance-ranked live search across dances, countries, states, regions & categories
/// - Live search suggestions dropdown while typing
/// - Recent searches (with remove & clear all)
/// - Popular searches chips
/// - Filters organized by Country, State, Region, and Dance Category
/// - Visual regional mosaic + Grid/List relevant results
class MoviraDiscoverScreen extends StatefulWidget {
  const MoviraDiscoverScreen({super.key, required this.onOpenDance});
  final ValueChanged<FolkDance> onOpenDance;

  @override
  State<MoviraDiscoverScreen> createState() => _MoviraDiscoverScreenState();
}

class _MoviraDiscoverScreenState extends State<MoviraDiscoverScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  String _query = '';
  String _country = 'All';
  String _stateFilter = 'All';
  String _region = 'All';
  String _category = 'All';
  String _level = 'All';
  bool _showSuggestions = false;

  final List<String> _recentSearches = ['Garba', 'Rajasthan', 'Flamenco'];

  static const List<String> _popularSearches = [
    'Garba',
    'India',
    'Harvest',
    'Flamenco',
    'Japan',
    'Devotional',
    'Bhangra',
    'Festival',
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  List<String> _options(String Function(FolkDance) pick, [Iterable<FolkDance>? src]) {
    final set = <String>{'All'};
    for (final d in (src ?? kMoviraDances)) {
      set.add(pick(d));
    }
    return set.toList();
  }

  void _applySearchTerm(String term, {bool recordRecent = true}) {
    final clean = term.trim();
    setState(() {
      _query = clean;
      _searchCtrl.text = clean;
      _searchCtrl.selection = TextSelection.fromPosition(TextPosition(offset: clean.length));
      _showSuggestions = false;
      if (recordRecent && clean.isNotEmpty) {
        _recentSearches.removeWhere((x) => x.toLowerCase() == clean.toLowerCase());
        _recentSearches.insert(0, clean);
        if (_recentSearches.length > 6) _recentSearches.removeLast();
      }
    });
    _focusNode.unfocus();
  }

  void _resetAll() {
    setState(() {
      _query = '';
      _searchCtrl.clear();
      _country = 'All';
      _stateFilter = 'All';
      _region = 'All';
      _category = 'All';
      _level = 'All';
      _showSuggestions = false;
    });
  }

  /// Generates fast, deduplicated suggestions spanning dances, states, countries & categories.
  List<(String label, String kind, FolkDance? dance)> get _suggestions {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    final out = <(String, String, FolkDance?)>[];
    final seen = <String>{};

    void add(String label, String kind, [FolkDance? dance]) {
      final key = '${kind.toLowerCase()}:${label.toLowerCase()}';
      if (seen.add(key)) out.add((label, kind, dance));
    }

    for (final d in kMoviraDances) {
      if (d.name.toLowerCase().contains(q)) add(d.name, 'Dance', d);
    }
    for (final d in kMoviraDances) {
      if (d.state.toLowerCase().contains(q)) add(d.state, 'State');
      if (d.country.toLowerCase().contains(q)) add(d.country, 'Country');
      if (d.region.toLowerCase().contains(q)) add(d.region, 'Region');
      if (d.category.toLowerCase().contains(q)) add(d.category, 'Category');
    }
    return out.take(6).toList();
  }

  int _scoreDance(FolkDance d, String q) {
    if (q.isEmpty) return d.isFeatured ? 50 : 10;
    final name = d.name.toLowerCase();
    final state = d.state.toLowerCase();
    final country = d.country.toLowerCase();
    final region = d.region.toLowerCase();
    final cat = d.category.toLowerCase();
    final desc = d.shortDescription.toLowerCase();
    final story = d.story.toLowerCase();

    var score = 0;
    if (name == q) {
      score += 120;
    } else if (name.startsWith(q)) {
      score += 90;
    } else if (name.contains(q)) {
      score += 65;
    }
    if (state.startsWith(q) || country.startsWith(q)) {
      score += 55;
    } else if (state.contains(q) || country.contains(q)) {
      score += 40;
    }
    if (cat.contains(q)) score += 38;
    if (region.contains(q)) score += 30;
    if (desc.contains(q)) score += 20;
    if (story.contains(q)) score += 10;
    return score;
  }

  List<FolkDance> get _results {
    final q = _query.trim().toLowerCase();
    final scored = <(FolkDance, int)>[];
    for (final d in kMoviraDances) {
      final matchesFilters = (_country == 'All' || d.country == _country) &&
          (_stateFilter == 'All' || d.state == _stateFilter) &&
          (_region == 'All' || d.region == _region) &&
          (_category == 'All' || d.category == _category) &&
          (_level == 'All' || d.level == _level);
      if (!matchesFilters) continue;
      final s = _scoreDance(d, q);
      if (q.isEmpty || s > 0) scored.add((d, s));
    }
    scored.sort((a, b) {
      final diff = b.$2.compareTo(a.$2);
      return diff != 0 ? diff : a.$1.name.compareTo(b.$1.name);
    });
    return scored.map((e) => e.$1).toList();
  }

  int get _activeFilters => [
        _country != 'All',
        _stateFilter != 'All',
        _region != 'All',
        _category != 'All',
        _level != 'All',
        _query.trim().isNotEmpty,
      ].where((x) => x).length;

  @override
  Widget build(BuildContext context) {
    final suggestions = _suggestions;
    final results = _results;
    final statePool = _country == 'All'
        ? kMoviraDances
        : kMoviraDances.where((d) => d.country == _country);

    final regionCounts = <String, int>{};
    for (final d in kMoviraDances) {
      regionCounts[d.region] = (regionCounts[d.region] ?? 0) + 1;
    }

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
          // Header
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Explore',
                      style: TextStyle(
                        fontFamily: 'Cinzel',
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Traditional folk dances from India & worldwide',
                      style: TextStyle(fontSize: 12.5, color: MoviraColors.muted),
                    ),
                  ],
                ),
              ),
              if (_activeFilters > 0)
                TextButton(
                  onPressed: _resetAll,
                  child: Text('Reset ($_activeFilters)'),
                ),
            ],
          ),
          const SizedBox(height: 14),

          // Fast Search Bar
          TextField(
            controller: _searchCtrl,
            focusNode: _focusNode,
            textInputAction: TextInputAction.search,
            onSubmitted: (v) => _applySearchTerm(v),
            onChanged: (v) => setState(() {
              _query = v;
              _showSuggestions = v.trim().isNotEmpty;
            }),
            decoration: InputDecoration(
              hintText: 'Search Garba, Punjab, Harvest, Spain…',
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
                        _showSuggestions = false;
                      }),
                    )
                  : null,
              filled: true,
              fillColor: MoviraColors.surfaceTint,
              contentPadding: const EdgeInsets.symmetric(vertical: 13),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: MoviraColors.lavenderBorder),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: MoviraColors.lavenderBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(
                  color: MoviraColors.imperialViolet,
                  width: 1.6,
                ),
              ),
            ),
          ),

          // Live Search Suggestions Panel
          if (_showSuggestions && suggestions.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: MoviraColors.lavenderBorder),
                boxShadow: [
                  BoxShadow(
                    color: MoviraColors.deepPurple.withValues(alpha: 0.12),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: suggestions.map((item) {
                  final (label, kind, dance) = item;
                  return ListTile(
                    dense: true,
                    leading: Icon(
                      dance != null
                          ? Icons.auto_awesome_rounded
                          : Icons.search_rounded,
                      size: 18,
                      color: MoviraColors.imperialViolet,
                    ),
                    title: Text(
                      label,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: MoviraColors.softLavender,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        kind,
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: MoviraColors.imperialViolet,
                        ),
                      ),
                    ),
                    onTap: () {
                      _applySearchTerm(label);
                      if (dance != null) widget.onOpenDance(dance);
                    },
                  );
                }).toList(),
              ),
            ),

          const SizedBox(height: 16),

          // Recent Searches
          if (_recentSearches.isNotEmpty && _query.isEmpty) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent Searches',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: MoviraColors.deepPurple,
                  ),
                ),
                TextButton(
                  onPressed: () => setState(_recentSearches.clear),
                  child: const Text('Clear all', style: TextStyle(fontSize: 12)),
                ),
              ],
            ),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: _recentSearches
                  .map(
                    (term) => InputChip(
                      label: Text(term),
                      avatar: const Icon(Icons.history_rounded, size: 15),
                      onPressed: () => _applySearchTerm(term),
                      onDeleted: () => setState(() => _recentSearches.remove(term)),
                      backgroundColor: MoviraColors.surfaceTint,
                      side: const BorderSide(color: MoviraColors.lavenderBorder),
                      labelStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: MoviraColors.deepPurple,
                      ),
                      shape: const StadiumBorder(),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 14),
          ],

          // Popular Searches
          const Text(
            'Popular Searches',
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: MoviraColors.deepPurple,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _popularSearches
                .map(
                  (term) => ActionChip(
                    label: Text(term),
                    avatar: const Icon(
                      Icons.trending_up_rounded,
                      size: 14,
                      color: MoviraColors.imperialViolet,
                    ),
                    onPressed: () => _applySearchTerm(term),
                    backgroundColor: MoviraColors.softLavender,
                    side: BorderSide.none,
                    labelStyle: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: MoviraColors.deepPurple,
                    ),
                    shape: const StadiumBorder(),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 18),

          // Organize by Country, State, Region, Category & Level
          const Text(
            'Filter by Origin & Category',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: MoviraColors.deepPurple,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _ExploreDropdown(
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
                child: _ExploreDropdown(
                  label: 'State',
                  value: _stateFilter,
                  options: _options((d) => d.state, statePool),
                  onChanged: (v) => setState(() => _stateFilter = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _ExploreDropdown(
                  label: 'Region',
                  value: _region,
                  options: _options((d) => d.region),
                  onChanged: (v) => setState(() => _region = v),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ExploreDropdown(
                  label: 'Category',
                  value: _category,
                  options: _options((d) => d.category),
                  onChanged: (v) => setState(() => _category = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 36,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: ['All', 'Beginner', 'Intermediate', 'Advanced'].map((l) {
                final active = l == _level;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(l),
                    selected: active,
                    onSelected: (_) => setState(() => _level = l),
                    selectedColor: MoviraColors.deepPurple,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: active ? Colors.white : MoviraColors.muted,
                    ),
                    shape: const StadiumBorder(),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 18),

          // Browse by Region Mosaic
          const Text(
            'Explore by Region',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: MoviraColors.deepPurple,
            ),
          ),
          const SizedBox(height: 8),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 9,
            crossAxisSpacing: 9,
            childAspectRatio: 2.1,
            children: regionCounts.entries.map((entry) {
              final selected = _region == entry.key;
              return GestureDetector(
                onTap: () => setState(
                  () => _region = selected ? 'All' : entry.key,
                ),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    gradient: MoviraColors.heroGradient,
                    borderRadius: BorderRadius.circular(18),
                    border: selected
                        ? Border.all(color: MoviraColors.heritageGold, width: 2.5)
                        : null,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        entry.key,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 13.5,
                        ),
                      ),
                      Text(
                        '${entry.value} dance${entry.value == 1 ? '' : 's'}',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),

          // Relevant Results List
          Text(
            _query.trim().isEmpty
                ? '${results.length} Folk Dances'
                : '${results.length} Relevant Result${results.length == 1 ? '' : 's'} for "${_query.trim()}"',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: MoviraColors.deepPurple,
            ),
          ),
          const SizedBox(height: 10),

          if (results.isEmpty)
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: MoviraColors.surfaceTint,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: MoviraColors.lavenderBorder),
              ),
              child: Column(
                children: [
                  const MoviraEmblem(size: 52),
                  const SizedBox(height: 8),
                  const Text(
                    'No relevant dances found',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: MoviraColors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Try searching by state, country, or clearing filters.',
                    style: TextStyle(fontSize: 12, color: MoviraColors.muted),
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: _resetAll,
                    style: FilledButton.styleFrom(
                      backgroundColor: MoviraColors.imperialViolet,
                    ),
                    child: const Text('Clear Filters'),
                  ),
                ],
              ),
            )
          else
            ...results.map(
              (d) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  onTap: () => widget.onOpenDance(d),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(color: MoviraColors.lavenderBorder),
                  ),
                  tileColor: Colors.white,
                  leading: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: d.gradientColors),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(child: MoviraEmblem(size: 40)),
                  ),
                  title: Text(
                    d.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: MoviraColors.deepPurple,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${d.state}, ${d.country} · ${d.category} · ${d.level}',
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: MoviraColors.imperialViolet,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        d.shortDescription,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  trailing: const Icon(
                    Icons.chevron_right_rounded,
                    color: MoviraColors.imperialViolet,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ExploreDropdown extends StatelessWidget {
  const _ExploreDropdown({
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
    final safe = options.contains(value) ? value : 'All';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: MoviraColors.surfaceTint,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: safe != 'All'
              ? MoviraColors.imperialViolet
              : MoviraColors.lavenderBorder,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: safe,
          isExpanded: true,
          icon: const Icon(
            Icons.expand_more_rounded,
            size: 18,
            color: MoviraColors.imperialViolet,
          ),
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: MoviraColors.deepPurple,
          ),
          items: options
              .map(
                (o) => DropdownMenuItem(
                  value: o,
                  child: Text(
                    o == 'All' ? '$label: All' : o,
                    overflow: TextOverflow.ellipsis,
                  ),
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
