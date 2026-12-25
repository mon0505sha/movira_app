import 'package:flutter/material.dart';
import '../models/folk_dance.dart';
import '../models/global_search.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';

/// Unified Global Search Screen:
/// Search across Dance Name, State, Country, Culture, Costume, Music & Category
/// with live suggestions, recent/popular searches, multi-filters, and matched-field attribution.
class MoviraGlobalSearchScreen extends StatefulWidget {
  const MoviraGlobalSearchScreen({
    super.key,
    required this.onOpenDance,
    this.initialQuery = '',
  });

  final ValueChanged<FolkDance> onOpenDance;
  final String initialQuery;

  @override
  State<MoviraGlobalSearchScreen> createState() => _MoviraGlobalSearchScreenState();
}

class _MoviraGlobalSearchScreenState extends State<MoviraGlobalSearchScreen> {
  late final TextEditingController _ctrl =
      TextEditingController(text: widget.initialQuery);
  final FocusNode _focus = FocusNode();

  SearchScope _scope = SearchScope.all;
  String _country = 'All';
  String _stateFilter = 'All';
  String _region = 'All';
  String _category = 'All';
  String _level = 'All';
  bool _showFilters = false;
  bool _showSuggestions = false;

  final List<String> _recent = ['Chaniya Choli', 'Dhol', 'Navratri', 'Japan'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus.requestFocus());
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  List<String> _opts(String Function(FolkDance) pick, [Iterable<FolkDance>? src]) {
    final s = <String>{'All'};
    for (final d in (src ?? kMoviraDances)) {
      s.add(pick(d));
    }
    return s.toList();
  }

  void _applyTerm(String term, {bool openIfExact = false}) {
    final clean = term.trim();
    setState(() {
      _ctrl.text = clean;
      _ctrl.selection = TextSelection.fromPosition(TextPosition(offset: clean.length));
      _showSuggestions = false;
      if (clean.isNotEmpty) {
        _recent.removeWhere((x) => x.toLowerCase() == clean.toLowerCase());
        _recent.insert(0, clean);
        if (_recent.length > 6) _recent.removeLast();
      }
    });
    _focus.unfocus();
    if (openIfExact) {
      for (final d in kMoviraDances) {
        if (d.name.toLowerCase() == clean.toLowerCase()) {
          widget.onOpenDance(d);
          return;
        }
      }
    }
  }

  void _resetFilters() {
    setState(() {
      _ctrl.clear();
      _scope = SearchScope.all;
      _country = 'All';
      _stateFilter = 'All';
      _region = 'All';
      _category = 'All';
      _level = 'All';
      _showSuggestions = false;
    });
  }

  int get _filterCount => [
        _scope != SearchScope.all,
        _country != 'All',
        _stateFilter != 'All',
        _region != 'All',
        _category != 'All',
        _level != 'All',
      ].where((x) => x).length;

  @override
  Widget build(BuildContext context) {
    final q = _ctrl.text;
    final suggestions = _showSuggestions
        ? MoviraGlobalSearchEngine.suggest(q, scope: _scope)
        : const <GlobalSearchSuggestion>[];
    final hits = MoviraGlobalSearchEngine.search(
      query: q,
      scope: _scope,
      country: _country,
      state: _stateFilter,
      region: _region,
      category: _category,
      level: _level,
    );
    final statePool = _country == 'All'
        ? kMoviraDances
        : kMoviraDances.where((d) => d.country == _country);

    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      body: SafeArea(
        child: Column(
          children: [
            // Sticky Search Header
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_rounded,
                        color: MoviraColors.deepPurple),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _ctrl,
                      focusNode: _focus,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (v) => _applyTerm(v),
                      onChanged: (v) => setState(() {
                        _showSuggestions = v.trim().isNotEmpty;
                      }),
                      decoration: InputDecoration(
                        hintText: 'Dance, state, costume, music, culture…',
                        prefixIcon: const Icon(Icons.search_rounded,
                            color: MoviraColors.imperialViolet, size: 20),
                        suffixIcon: q.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.close_rounded, size: 18),
                                onPressed: () => setState(() {
                                  _ctrl.clear();
                                  _showSuggestions = false;
                                }),
                              )
                            : null,
                        filled: true,
                        fillColor: MoviraColors.surfaceTint,
                        contentPadding: const EdgeInsets.symmetric(vertical: 11),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: const BorderSide(
                            color: MoviraColors.lavenderBorder,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: const BorderSide(
                            color: MoviraColors.lavenderBorder,
                          ),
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
                  ),
                  const SizedBox(width: 6),
                  Badge(
                    isLabelVisible: _filterCount > 0,
                    label: Text('$_filterCount'),
                    backgroundColor: MoviraColors.imperialViolet,
                    child: IconButton.filledTonal(
                      onPressed: () => setState(() => _showFilters = !_showFilters),
                      style: IconButton.styleFrom(
                        backgroundColor: _showFilters
                            ? MoviraColors.deepPurple
                            : MoviraColors.softLavender,
                        foregroundColor: _showFilters
                            ? MoviraColors.heritageGold
                            : MoviraColors.imperialViolet,
                      ),
                      icon: const Icon(Icons.tune_rounded, size: 20),
                    ),
                  ),
                ],
              ),
            ),

            // Search Field Scope Chips
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: SearchScope.values.length,
                separatorBuilder: (_, __) => const SizedBox(width: 7),
                itemBuilder: (_, i) {
                  final sc = SearchScope.values[i];
                  final active = sc == _scope;
                  return ChoiceChip(
                    label: Text(sc.label),
                    selected: active,
                    onSelected: (_) => setState(() {
                      _scope = sc;
                      _showSuggestions = _ctrl.text.trim().isNotEmpty;
                    }),
                    selectedColor: MoviraColors.deepPurple,
                    backgroundColor: MoviraColors.pureWhite,
                    labelStyle: TextStyle(
                      fontSize: 11.5,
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
            const SizedBox(height: 8),

            // Scrollable Results Body
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                children: [
                  // Expandable Filters Panel
                  if (_showFilters)
                    Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: MoviraColors.surfaceTint,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: MoviraColors.lavenderBorder),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Refine Results',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: MoviraColors.deepPurple,
                                ),
                              ),
                              TextButton(
                                onPressed: _resetFilters,
                                child: const Text('Reset All'),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: _dd('Country', _country,
                                    _opts((d) => d.country), (v) {
                                  setState(() {
                                    _country = v;
                                    _stateFilter = 'All';
                                  });
                                }),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _dd('State', _stateFilter,
                                    _opts((d) => d.state, statePool),
                                    (v) => setState(() => _stateFilter = v)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: _dd('Region', _region,
                                    _opts((d) => d.region),
                                    (v) => setState(() => _region = v)),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: _dd('Category', _category,
                                    _opts((d) => d.category),
                                    (v) => setState(() => _category = v)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            children: ['All', 'Beginner', 'Intermediate', 'Advanced']
                                .map((l) => ChoiceChip(
                                      label: Text(l),
                                      selected: l == _level,
                                      onSelected: (_) =>
                                          setState(() => _level = l),
                                    ))
                                .toList(),
                          ),
                        ],
                      ),
                    ),

                  // Live Suggestions
                  if (suggestions.isNotEmpty) ...[
                    Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: MoviraColors.lavenderBorder),
                        boxShadow: [
                          BoxShadow(
                            color: MoviraColors.deepPurple.withValues(alpha: 0.1),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        children: suggestions
                            .map(
                              (s) => ListTile(
                                dense: true,
                                leading: Icon(
                                  s.dance != null
                                      ? Icons.auto_awesome_rounded
                                      : Icons.search_rounded,
                                  size: 18,
                                  color: MoviraColors.imperialViolet,
                                ),
                                title: Text(
                                  s.label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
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
                                    s.kind,
                                    style: const TextStyle(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                      color: MoviraColors.imperialViolet,
                                    ),
                                  ),
                                ),
                                onTap: () => _applyTerm(
                                  s.label,
                                  openIfExact: s.dance != null,
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ],

                  // Recent Searches
                  if (q.trim().isEmpty && _recent.isNotEmpty) ...[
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
                          onPressed: () => setState(_recent.clear),
                          child: const Text('Clear all'),
                        ),
                      ],
                    ),
                    Wrap(
                      spacing: 7,
                      runSpacing: 6,
                      children: _recent
                          .map(
                            (t) => InputChip(
                              avatar: const Icon(Icons.history_rounded, size: 15),
                              label: Text(t),
                              onPressed: () => _applyTerm(t),
                              onDeleted: () => setState(() => _recent.remove(t)),
                              backgroundColor: MoviraColors.surfaceTint,
                              shape: const StadiumBorder(),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 14),
                  ],

                  // Popular Searches (covering costumes, music, culture, dances)
                  if (q.trim().isEmpty) ...[
                    const Text(
                      'Popular Across Movira',
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 7,
                      runSpacing: 7,
                      children: MoviraGlobalSearchEngine.popularSearches
                          .map(
                            (t) => ActionChip(
                              avatar: const Icon(
                                Icons.trending_up_rounded,
                                size: 14,
                                color: MoviraColors.imperialViolet,
                              ),
                              label: Text(t),
                              onPressed: () => _applyTerm(t),
                              backgroundColor: MoviraColors.softLavender,
                              side: BorderSide.none,
                              shape: const StadiumBorder(),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 18),
                  ],

                  // Relevant Results
                  Text(
                    q.trim().isEmpty
                        ? 'All Traditions (${hits.length})'
                        : '${hits.length} Result${hits.length == 1 ? '' : 's'} for "${q.trim()}"',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: MoviraColors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 10),

                  if (hits.isEmpty)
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
                            'No matches across selected fields',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: MoviraColors.deepPurple,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Try searching "Dhol", "Yukata", "Navratri", or switching scope to All Fields.',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 12, color: MoviraColors.muted),
                          ),
                          const SizedBox(height: 12),
                          FilledButton(
                            onPressed: _resetFilters,
                            style: FilledButton.styleFrom(
                              backgroundColor: MoviraColors.imperialViolet,
                            ),
                            child: const Text('Reset Search'),
                          ),
                        ],
                      ),
                    )
                  else
                    ...hits.map(
                      (h) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: InkWell(
                          onTap: () => widget.onOpenDance(h.dance),
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: MoviraColors.lavenderBorder,
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 66,
                                  height: 76,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: h.dance.gradientColors,
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Center(child: MoviraEmblem(size: 42)),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        h.dance.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 15,
                                          color: MoviraColors.deepPurple,
                                        ),
                                      ),
                                      Text(
                                        '${h.dance.state}, ${h.dance.country} · ${h.dance.category}',
                                        style: const TextStyle(
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w700,
                                          color: MoviraColors.imperialViolet,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: MoviraColors.softGold,
                                          borderRadius: BorderRadius.circular(99),
                                        ),
                                        child: Text(
                                          '${h.matchedField}: ${h.matchedSnippet}',
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w700,
                                            color: Color(0xFF8A5A00),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right_rounded,
                                  color: MoviraColors.imperialViolet,
                                ),
                              ],
                            ),
                          ),
                        ),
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

  Widget _dd(
    String label,
    String value,
    List<String> options,
    ValueChanged<String> onChanged,
  ) {
    final safe = options.contains(value) ? value : 'All';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: MoviraColors.lavenderBorder),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: safe,
          isExpanded: true,
          style: const TextStyle(
            fontSize: 12,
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
