import 'package:flutter/material.dart';
import '../models/auth_state.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';
import '../widgets/movira_share_sheet.dart';

class CollectionSavedItem {
  const CollectionSavedItem({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    this.danceId,
  });

  final String id;
  /// 'Dance' | 'Video' | 'Tutorial' | 'Article' | 'Fact'
  final String type;
  final String title;
  final String subtitle;
  final String? danceId;
}

class UserCollection {
  UserCollection({
    required this.id,
    required this.name,
    required this.items,
  });

  final String id;
  String name;
  final List<CollectionSavedItem> items;
}

class MoviraSavedScreen extends StatefulWidget {
  const MoviraSavedScreen({
    super.key,
    required this.savedIds,
    required this.onOpenDance,
    this.isGuest = false,
    this.userEmail = '',
    this.onRequestAuth,
  });

  final Set<String> savedIds;
  final ValueChanged<FolkDance> onOpenDance;
  final bool isGuest;
  final String userEmail;
  final VoidCallback? onRequestAuth;

  @override
  State<MoviraSavedScreen> createState() => _MoviraSavedScreenState();
}

class _MoviraSavedScreenState extends State<MoviraSavedScreen> {
  String _selectedType = 'All';
  int _activeCollectionIdx = 0;
  DateTime _lastSynced = DateTime.now();

  late final List<UserCollection> _collections = [
    UserCollection(
      id: 'col_favorites',
      name: 'Favourite Dances & Videos',
      items: [
        const CollectionSavedItem(
          id: 'c_garba_dance',
          type: 'Dance',
          title: 'Garba',
          subtitle: 'Gujarat, India · Navratri Circle Dance',
          danceId: 'garba',
        ),
        const CollectionSavedItem(
          id: 'c_flamenco_vid',
          type: 'Video',
          title: 'Seville Tablao Flamenco Showcase',
          subtitle: 'YouTube · Cultural Showcase (04:10)',
          danceId: 'flamenco',
        ),
        const CollectionSavedItem(
          id: 'c_lavani_tut',
          type: 'Tutorial',
          title: 'Lavani Dholki & Nauvari Step Tutorial',
          subtitle: 'Intermediate · 3 Steps · Maharashtra',
          danceId: 'lavani',
        ),
      ],
    ),
    UserCollection(
      id: 'col_cultural',
      name: 'Articles & Cultural Facts',
      items: [
        const CollectionSavedItem(
          id: 'c_unesco_art',
          type: 'Article',
          title: 'UNESCO Intangible Heritage Folk Dances',
          subtitle: 'Garba (2023), Kalbelia (2010), Flamenco (2010), Tango (2009)',
          danceId: 'kalbelia',
        ),
        const CollectionSavedItem(
          id: 'c_kathak_fact',
          type: 'Fact',
          title: 'Kathak Tatkar & Flamenco Zapateado Bridge',
          subtitle: 'Shared Romani–Andalusian percussive footwork lineage',
          danceId: 'flamenco',
        ),
      ],
    ),
  ];

  static const List<String> _itemTypes = [
    'All',
    'Dance',
    'Video',
    'Tutorial',
    'Article',
    'Fact',
  ];

  void _syncToAccount() {
    setState(() => _lastSynced = DateTime.now());
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Synced ${_collections.length} collections to ${widget.userEmail.isEmpty ? "your account" : widget.userEmail} across devices',
        ),
      ),
    );
  }

  Future<void> _createCollectionDialog() async {
    final ctrl = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Collection'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'e.g. South Indian Festivals'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: const Text('Create'),
          ),
        ],
      ),
    );
    if (name != null && name.isNotEmpty) {
      setState(() {
        _collections.add(
          UserCollection(
            id: 'col_${DateTime.now().millisecondsSinceEpoch}',
            name: name,
            items: [],
          ),
        );
        _activeCollectionIdx = _collections.length - 1;
        _lastSynced = DateTime.now();
      });
    }
  }

  Future<void> _renameCollectionDialog(UserCollection col) async {
    final ctrl = TextEditingController(text: col.name);
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Rename Collection'),
        content: TextField(controller: ctrl, autofocus: true),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (name != null && name.isNotEmpty) {
      setState(() {
        col.name = name;
        _lastSynced = DateTime.now();
      });
    }
  }

  void _addDiscoveryToActive(FolkDance d, String type) {
    final col = _collections[_activeCollectionIdx];
    final id = '${type.toLowerCase()}_${d.id}';
    if (col.items.any((x) => x.id == id)) return;
    setState(() {
      col.items.insert(
        0,
        CollectionSavedItem(
          id: id,
          type: type,
          title: type == 'Fact'
              ? '${d.name} Cultural Fact'
              : (type == 'Article' ? '${d.name} Heritage Guide' : d.name),
          subtitle: type == 'Fact'
              ? (d.interestingFacts.isNotEmpty ? d.interestingFacts.first : d.story)
              : '${d.origin} · ${d.category}',
          danceId: d.id,
        ),
      );
      _lastSynced = DateTime.now();
    });
  }

  @override
  Widget build(BuildContext context) {
    final col = _collections[_activeCollectionIdx];
    final visibleItems = _selectedType == 'All'
        ? col.items
        : col.items.where((x) => x.type == _selectedType).toList();
    final syncTime =
        '${_lastSynced.hour.toString().padLeft(2, '0')}:${_lastSynced.minute.toString().padLeft(2, '0')}';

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
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Collections',
                      style: TextStyle(
                        fontFamily: 'Cinzel',
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                    Text(
                      'Dances, videos, tutorials, articles & cultural facts',
                      style: TextStyle(fontSize: 12, color: MoviraColors.muted),
                    ),
                  ],
                ),
              ),
              if (!widget.isGuest)
                IconButton.filled(
                  onPressed: _createCollectionDialog,
                  style: IconButton.styleFrom(
                    backgroundColor: MoviraColors.deepPurple,
                    foregroundColor: const Color(0xFFFDE68A),
                  ),
                  icon: const Icon(Icons.create_new_folder_rounded),
                  tooltip: 'Create Collection',
                ),
            ],
          ),
          const SizedBox(height: 12),

          if (widget.isGuest)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: MoviraColors.softLavender,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: MoviraColors.lavenderBorder),
              ),
              child: Column(
                children: [
                  const MoviraEmblem(size: 56),
                  const SizedBox(height: 12),
                  const Text(
                    'Sign in to sync your collections',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                      color: MoviraColors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Create custom collections and sync saved dances, videos, tutorials & facts across all your devices.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12.5, color: MoviraColors.muted),
                  ),
                  const SizedBox(height: 14),
                  FilledButton(
                    onPressed: widget.onRequestAuth,
                    style: FilledButton.styleFrom(
                      backgroundColor: MoviraColors.imperialViolet,
                    ),
                    child: const Text('Sign In / Create Account'),
                  ),
                ],
              ),
            )
          else ...[
            // Account Sync Banner
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                gradient: MoviraColors.heroGradient,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.cloud_done_rounded,
                    color: Color(0xFFFDE68A),
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.userEmail.isEmpty
                              ? 'Account Cloud Sync Active'
                              : 'Synced to ${widget.userEmail}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'Last synced across devices at $syncTime',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 10.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: _syncToAccount,
                    child: const Text(
                      'Sync Now',
                      style: TextStyle(
                        color: Color(0xFFFDE68A),
                        fontWeight: FontWeight.w800,
                        fontSize: 11.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Custom Collection Selector
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _collections.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final active = i == _activeCollectionIdx;
                  final c = _collections[i];
                  return ChoiceChip(
                    label: Text('${c.name} (${c.items.length})'),
                    selected: active,
                    onSelected: (_) => setState(() => _activeCollectionIdx = i),
                    selectedColor: MoviraColors.deepPurple,
                    backgroundColor: MoviraColors.softLavender,
                    labelStyle: TextStyle(
                      color: active ? Colors.white : MoviraColors.deepPurple,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),

            // Rename Active Collection Row
            Row(
              children: [
                Text(
                  col.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    color: MoviraColors.deepPurple,
                  ),
                ),
                const SizedBox(width: 6),
                InkWell(
                  onTap: () => _renameCollectionDialog(col),
                  borderRadius: BorderRadius.circular(8),
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(
                      Icons.edit_rounded,
                      size: 16,
                      color: MoviraColors.imperialViolet,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Type Filter Chips
            SizedBox(
              height: 34,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _itemTypes.length,
                separatorBuilder: (_, __) => const SizedBox(width: 6),
                itemBuilder: (_, i) {
                  final t = _itemTypes[i];
                  final active = _selectedType == t;
                  return FilterChip(
                    label: Text(t),
                    selected: active,
                    onSelected: (_) => setState(() => _selectedType = t),
                    selectedColor: MoviraColors.imperialViolet,
                    labelStyle: TextStyle(
                      color: active ? Colors.white : MoviraColors.deepPurple,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            if (visibleItems.isEmpty)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: MoviraColors.softLavender,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    const Text(
                      'No items in this collection yet',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        ActionChip(
                          label: const Text('+ Save Bhangra Dance'),
                          onPressed: () => _addDiscoveryToActive(
                            kMoviraDances.firstWhere((d) => d.id == 'bhangra'),
                            'Dance',
                          ),
                        ),
                        ActionChip(
                          label: const Text('+ Save Hula Fact'),
                          onPressed: () => _addDiscoveryToActive(
                            kMoviraDances.firstWhere((d) => d.id == 'hula'),
                            'Fact',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              )
            else
              ...visibleItems.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    onTap: item.danceId == null
                        ? null
                        : () {
                            final d = kMoviraDances.firstWhere(
                              (x) => x.id == item.danceId,
                              orElse: () => kMoviraDances.first,
                            );
                            widget.onOpenDance(d);
                          },
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                      side: const BorderSide(color: MoviraColors.lavenderBorder),
                    ),
                    leading: CircleAvatar(
                      backgroundColor: MoviraColors.softLavender,
                      child: Text(
                        item.type[0],
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: MoviraColors.imperialViolet,
                        ),
                      ),
                    ),
                    title: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          margin: const EdgeInsets.only(right: 6),
                          decoration: BoxDecoration(
                            color: MoviraColors.softLavender,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            item.type,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: MoviraColors.imperialViolet,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            item.title,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    subtitle: Text(
                      item.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 11.5),
                    ),
                    trailing: IconButton(
                      tooltip: 'Remove Item',
                      onPressed: () => setState(() {
                        col.items.removeWhere((x) => x.id == item.id);
                        _lastSynced = DateTime.now();
                      }),
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        color: MoviraColors.muted,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class MoviraProfileScreen extends StatefulWidget {
  const MoviraProfileScreen({
    super.key,
    required this.authController,
    required this.onRequestAuth,
    this.completedTutorialCount = 1,
    this.savedCollectionCount = 2,
    this.quizBestScore = 0,
    this.achievements = const {'first_quiz'},
    this.onOpenCollections,
  });

  final MoviraAuthController authController;
  final VoidCallback onRequestAuth;
  final int completedTutorialCount;
  final int savedCollectionCount;
  final int quizBestScore;
  final Set<String> achievements;
  final VoidCallback? onOpenCollections;

  @override
  State<MoviraProfileScreen> createState() => _MoviraProfileScreenState();
}

class _MoviraProfileScreenState extends State<MoviraProfileScreen> {
  String _customName = '';
  String _learningLevel = 'Intermediate';
  String _avatarIcon = '🪷';
  final Set<String> _favouriteStyles = {'Garba', 'Lavani', 'Flamenco'};
  bool _dailyReminder = true;
  bool _hapticBeat = true;
  bool _offlinePack = false;
  bool _cloudSync = true;

  static const List<String> _avatarChoices = ['🪷', '💃', '🥁', '👑', '🌍'];
  static const List<String> _styleChoices = [
    'Garba',
    'Bhangra',
    'Lavani',
    'Kalbelia',
    'Flamenco',
    'Irish Dance',
    'Hula',
    'Argentine Tango',
  ];

  Future<void> _openEditProfileDialog(String currentName) async {
    final nameCtrl = TextEditingController(text: currentName);
    var tempLevel = _learningLevel;
    var tempAvatar = _avatarIcon;
    final tempStyles = Set<String>.from(_favouriteStyles);

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Edit Profile',
                  style: TextStyle(
                    fontFamily: 'Cinzel',
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: MoviraColors.deepPurple,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Profile Picture',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Row(
                  children: _avatarChoices.map((av) {
                    final active = tempAvatar == av;
                    return GestureDetector(
                      onTap: () => setModalState(() => tempAvatar = av),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: active
                              ? MoviraColors.deepPurple
                              : MoviraColors.softLavender,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(av, style: const TextStyle(fontSize: 20)),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Learning Level',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: ['Beginner', 'Intermediate', 'Advanced'].map((l) {
                    return ChoiceChip(
                      label: Text(l),
                      selected: tempLevel == l,
                      onSelected: (_) => setModalState(() => tempLevel = l),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Favourite Dance Styles',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: _styleChoices.map((s) {
                    final selected = tempStyles.contains(s);
                    return FilterChip(
                      label: Text(s),
                      selected: selected,
                      onSelected: (_) => setModalState(() {
                        if (!tempStyles.add(s)) tempStyles.remove(s);
                      }),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      setState(() {
                        if (nameCtrl.text.trim().isNotEmpty) {
                          _customName = nameCtrl.text.trim();
                        }
                        _learningLevel = tempLevel;
                        _avatarIcon = tempAvatar;
                        _favouriteStyles
                          ..clear()
                          ..addAll(tempStyles);
                      });
                      Navigator.pop(ctx);
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: MoviraColors.deepPurple,
                    ),
                    child: const Text('Save Profile Changes'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = widget.authController.user;
    final isGuest = !widget.authController.isAuthenticated;
    final displayName = _customName.isNotEmpty ? _customName : user.name;

    return ListView(
      padding: const EdgeInsets.only(bottom: MoviraSpacing.navBottomPad),
      children: [
        // Hero Header
        Container(
          padding: EdgeInsets.fromLTRB(
            20,
            MediaQuery.of(context).padding.top + 20,
            20,
            28,
          ),
          decoration: const BoxDecoration(
            gradient: MoviraColors.heroGradient,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () => _openEditProfileDialog(displayName),
                    icon: const Icon(
                      Icons.edit_rounded,
                      size: 16,
                      color: Color(0xFFFDE68A),
                    ),
                    label: const Text(
                      'Edit Profile',
                      style: TextStyle(
                        color: Color(0xFFFDE68A),
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              CircleAvatar(
                radius: 40,
                backgroundColor: MoviraColors.heritageGold,
                child: CircleAvatar(
                  radius: 37,
                  backgroundColor: MoviraColors.midPurple,
                  child: Text(
                    _avatarIcon,
                    style: const TextStyle(fontSize: 32),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                displayName,
                style: const TextStyle(
                  fontFamily: 'Cinzel',
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                isGuest
                    ? 'Guest Explorer · $_learningLevel'
                    : '${user.email} · $_learningLevel Level',
                style: const TextStyle(
                  color: Color(0xFFFDE68A),
                  fontWeight: FontWeight.w700,
                  fontSize: 12.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isGuest)
                Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: MoviraColors.softLavender,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: MoviraColors.lavenderBorder),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Unlock Full Account Sync',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: MoviraColors.deepPurple,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Save collections, quiz scores & sync across devices.',
                              style: TextStyle(
                                fontSize: 12,
                                color: MoviraColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: widget.onRequestAuth,
                        style: FilledButton.styleFrom(
                          backgroundColor: MoviraColors.imperialViolet,
                        ),
                        child: const Text('Sign In'),
                      ),
                    ],
                  ),
                ),

              // Learning Statistics Grid
              const Text(
                'Learning Statistics',
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                  color: MoviraColors.deepPurple,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _StatBox(
                    value: '${widget.completedTutorialCount}',
                    label: 'Tutorials Done',
                  ),
                  const SizedBox(width: 8),
                  _StatBox(
                    value: '${widget.quizBestScore}',
                    label: 'Best Quiz Pts',
                  ),
                  const SizedBox(width: 8),
                  _StatBox(
                    value: '${widget.savedCollectionCount}',
                    label: 'Collections',
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Favourite Dance Styles
              const Text(
                'Favourite Dance Styles',
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                  color: MoviraColors.deepPurple,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: _favouriteStyles
                    .map(
                      (s) => Chip(
                        label: Text(
                          s,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: MoviraColors.deepPurple,
                          ),
                        ),
                        backgroundColor: MoviraColors.softLavender,
                        side: const BorderSide(
                          color: MoviraColors.lavenderBorder,
                        ),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 16),

              // Achievements
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Achievements (${widget.achievements.length + 2})',
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => showMoviraShareSheet(
                      context,
                      MoviraSharePayload(
                        type: 'Achievement',
                        title: '$displayName · $_learningLevel',
                        subtitle:
                            'Unlocked ${widget.achievements.length + 2} cultural badges & ${widget.completedTutorialCount} tutorial steps on MOVIRA!',
                        deepLink: 'movira://profile/achievements',
                        badgeText: '👑 CULTURAL HERITAGE',
                      ),
                    ),
                    icon: const Icon(Icons.share_rounded, size: 16),
                    label: const Text('Share'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: const [
                  _BadgePill(icon: '★', title: 'First Spin'),
                  _BadgePill(icon: '◈', title: '3 Cultures'),
                  _BadgePill(icon: '♪', title: '7-Day Streak'),
                  _BadgePill(icon: '🏆', title: 'Quiz Explorer'),
                ],
              ),
              const SizedBox(height: 16),

              // Saved Collections Shortcut
              if (widget.onOpenCollections != null)
                ListTile(
                  onTap: widget.onOpenCollections,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: const BorderSide(color: MoviraColors.lavenderBorder),
                  ),
                  leading: const CircleAvatar(
                    backgroundColor: MoviraColors.softLavender,
                    child: Icon(
                      Icons.collections_bookmark_rounded,
                      color: MoviraColors.imperialViolet,
                    ),
                  ),
                  title: const Text(
                    'Saved Collections',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(
                    '${widget.savedCollectionCount} synced collections',
                  ),
                  trailing: const Icon(Icons.chevron_right_rounded),
                ),
              const SizedBox(height: 16),

              // Account Settings
              const Text(
                'Account Settings',
                style: TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w800,
                  color: MoviraColors.deepPurple,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      value: _dailyReminder,
                      onChanged: (v) => setState(() => _dailyReminder = v),
                      title: const Text(
                        'Daily Practice Reminder',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: const Text('6:30 PM gentle chime'),
                    ),
                    SwitchListTile(
                      value: _hapticBeat,
                      onChanged: (v) => setState(() => _hapticBeat = v),
                      title: const Text(
                        'Haptic Beat Pulse',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: const Text('Feel tempo on Android'),
                    ),
                    SwitchListTile(
                      value: _offlinePack,
                      onChanged: (v) => setState(() => _offlinePack = v),
                      title: const Text(
                        'Offline Lesson Pack',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: const Text('Preload saved folk steps'),
                    ),
                    SwitchListTile(
                      value: _cloudSync,
                      onChanged: (v) => setState(() => _cloudSync = v),
                      title: const Text(
                        'Cross-Device Cloud Sync',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      subtitle: const Text('Sync collections & quiz scores'),
                    ),
                  ],
                ),
              ),
              if (!isGuest) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      widget.authController.signOut();
                      widget.onRequestAuth();
                    },
                    icon: const Icon(Icons.logout_rounded),
                    label: const Text('Sign Out'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: MoviraColors.softLavender,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: MoviraColors.lavenderBorder),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: MoviraColors.deepPurple,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: MoviraColors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BadgePill extends StatelessWidget {
  const _BadgePill({required this.icon, required this.title});
  final String icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF5FF),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: MoviraColors.lavenderBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icon, style: const TextStyle(fontSize: 14)),
          const SizedBox(width: 6),
          Text(
            title,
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
