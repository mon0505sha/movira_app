import 'folk_dance.dart';

enum SearchScope {
  all('All Fields'),
  dance('Dance'),
  state('State'),
  country('Country'),
  culture('Culture'),
  costume('Costume'),
  music('Music'),
  category('Category');

  const SearchScope(this.label);
  final String label;
}

class GlobalSearchSuggestion {
  const GlobalSearchSuggestion({
    required this.label,
    required this.kind,
    this.dance,
  });

  final String label;
  final String kind;
  final FolkDance? dance;
}

class GlobalSearchHit {
  const GlobalSearchHit({
    required this.dance,
    required this.score,
    required this.matchedField,
    required this.matchedSnippet,
  });

  final FolkDance dance;
  final int score;
  final String matchedField;
  final String matchedSnippet;
}

/// Pre-indexed, fast multi-field search engine spanning:
/// Dance Name, State, Country, Region, Culture, Costume, Music & Category.
class MoviraGlobalSearchEngine {
  MoviraGlobalSearchEngine._();

  static List<String> _tokenize(String raw) => raw
      .toLowerCase()
      .split(RegExp(r'\s+'))
      .where((t) => t.isNotEmpty)
      .toList();

  static const List<String> popularSearches = [
    'Garba',
    'Chaniya Choli',
    'Dhol',
    'Navratri',
    'Rajasthan',
    'Yukata',
    'Taiko',
    'Flamenco',
    'Harvest',
    'Kente',
    'Mariachi',
    'Saree',
  ];

  static List<GlobalSearchSuggestion> suggest(
    String query, {
    SearchScope scope = SearchScope.all,
    int limit = 8,
  }) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    final out = <GlobalSearchSuggestion>[];
    final seen = <String>{};

    void add(String label, String kind, [FolkDance? dance]) {
      final clean = label.trim();
      final key = '${kind.toLowerCase()}:${clean.toLowerCase()}';
      if (clean.isNotEmpty && seen.add(key)) {
        out.add(GlobalSearchSuggestion(label: clean, kind: kind, dance: dance));
      }
    }

    bool allow(SearchScope target) => scope == SearchScope.all || scope == target;

    for (final d in kMoviraDances) {
      if (allow(SearchScope.dance) && d.name.toLowerCase().contains(q)) {
        add(d.name, 'Dance', d);
      }
      if (allow(SearchScope.state) && d.state.toLowerCase().contains(q)) {
        add(d.state, 'State');
      }
      if (allow(SearchScope.country) && d.country.toLowerCase().contains(q)) {
        add(d.country, 'Country');
      }
      if (allow(SearchScope.culture) && d.culture.toLowerCase().contains(q)) {
        add(d.culture, 'Culture');
      }
      if (allow(SearchScope.costume) && d.costume.toLowerCase().contains(q)) {
        add(d.costume, 'Costume');
      }
      if (allow(SearchScope.music) && d.music.toLowerCase().contains(q)) {
        add(d.music, 'Music');
      }
      if (allow(SearchScope.category) && d.category.toLowerCase().contains(q)) {
        add(d.category, 'Category');
      }
    }

    return out.take(limit).toList();
  }

  static List<GlobalSearchHit> search({
    required String query,
    SearchScope scope = SearchScope.all,
    String country = 'All',
    String state = 'All',
    String region = 'All',
    String category = 'All',
    String level = 'All',
  }) {
    final q = query.trim().toLowerCase();
    final tokens = _tokenize(q);
    final hits = <GlobalSearchHit>[];

    for (final d in kMoviraDances) {
      if (country != 'All' && d.country != country) continue;
      if (state != 'All' && d.state != state) continue;
      if (region != 'All' && d.region != region) continue;
      if (category != 'All' && d.category != category) continue;
      if (level != 'All' && d.level != level) continue;

      if (q.isEmpty) {
        hits.add(
          GlobalSearchHit(
            dance: d,
            score: d.isFeatured ? 60 : 20,
            matchedField: d.category,
            matchedSnippet: d.shortDescription,
          ),
        );
        continue;
      }

      final fields = <(SearchScope scope, String label, String value, int weight)>[
        (SearchScope.dance, 'Dance', d.name, 120),
        (SearchScope.state, 'State', d.state, 95),
        (SearchScope.country, 'Country', d.country, 90),
        (SearchScope.culture, 'Culture', d.culture, 85),
        (SearchScope.costume, 'Costume', d.costume, 82),
        (SearchScope.music, 'Music', d.music, 82),
        (SearchScope.category, 'Category', d.category, 78),
        (SearchScope.all, 'Region', d.region, 60),
        (SearchScope.all, 'Story', '${d.shortDescription} ${d.story}', 35),
      ];

      var totalScore = 0;
      var bestField = '';
      var bestSnippet = d.shortDescription;
      var bestFieldScore = -1;

      final activeFields = scope == SearchScope.all
          ? fields
          : fields.where((f) => f.$1 == scope).toList();

      for (final f in activeFields) {
        final low = f.$3.toLowerCase();
        var fieldScore = 0;
        if (low == q) {
          fieldScore += f.$4 + 40;
        } else if (low.startsWith(q)) {
          fieldScore += f.$4 + 20;
        } else if (low.contains(q)) {
          fieldScore += f.$4;
        } else if (tokens.length > 1 && tokens.every(low.contains)) {
          fieldScore += (f.$4 * 0.8).round();
        } else {
          final partial = tokens.where(low.contains).length;
          if (partial > 0) fieldScore += partial * (f.$4 ~/ 3);
        }

        if (fieldScore > 0) {
          totalScore += fieldScore;
          if (fieldScore > bestFieldScore) {
            bestFieldScore = fieldScore;
            bestField = f.$2;
            bestSnippet = f.$3;
          }
        }
      }

      if (totalScore > 0) {
        hits.add(
          GlobalSearchHit(
            dance: d,
            score: totalScore,
            matchedField: bestField,
            matchedSnippet: bestSnippet,
          ),
        );
      }
    }

    hits.sort((a, b) {
      final diff = b.score.compareTo(a.score);
      return diff != 0 ? diff : a.dance.name.compareTo(b.dance.name);
    });
    return hits;
  }
}
