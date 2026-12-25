import 'package:flutter/material.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_share_sheet.dart';

class CommunityComment {
  const CommunityComment({
    required this.author,
    required this.text,
    required this.timeLabel,
  });

  final String author;
  final String text;
  final String timeLabel;
}

class CommunityPost {
  CommunityPost({
    required this.id,
    required this.author,
    required this.category,
    required this.danceTag,
    required this.content,
    required this.timeLabel,
    required this.visibility,
    this.likes = 0,
    this.isLiked = false,
    this.isBookmarked = false,
    this.isReported = false,
    List<CommunityComment>? comments,
  }) : comments = comments ?? [];

  final String id;
  final String author;
  /// 'Discovery' | 'Cultural Knowledge' | 'Learning Experience'
  final String category;
  final String danceTag;
  final String content;
  final String timeLabel;
  /// 'Public' | 'Followers' | 'Private'
  final String visibility;
  int likes;
  bool isLiked;
  bool isBookmarked;
  bool isReported;
  final List<CommunityComment> comments;
}

/// MOVIRA Cultural Community Section:
/// - Share folk dance discoveries, cultural knowledge, and learning experiences
/// - Likes, Comments, Bookmarks, Reporting & Sharing options
/// - Community Guidelines, Moderation queue & Privacy Controls
class MoviraCommunityScreen extends StatefulWidget {
  const MoviraCommunityScreen({
    super.key,
    required this.userName,
    required this.isGuest,
    this.onRequestAuth,
  });

  final String userName;
  final bool isGuest;
  final VoidCallback? onRequestAuth;

  @override
  State<MoviraCommunityScreen> createState() => _MoviraCommunityScreenState();
}

class _MoviraCommunityScreenState extends State<MoviraCommunityScreen> {
  String _selectedFilter = 'All';
  String _defaultVisibility = 'Public';
  bool _allowComments = true;
  bool _hideReported = true;

  final List<CommunityPost> _posts = [
    CommunityPost(
      id: 'p1',
      author: 'Meera Nair',
      category: 'Cultural Knowledge',
      danceTag: 'Theyyam · Kerala',
      content:
          'Visited a sacred kavu in Kannur last week—the live Chenda and Elathalam percussion before Theyyam begins gives you goosebumps. Always credit the traditional Kolakkaran families who preserve the face-painting art.',
      timeLabel: '2h ago',
      visibility: 'Public',
      likes: 42,
      comments: [
        const CommunityComment(
          author: 'Rohan Desai',
          text: 'Thank you for sharing this! The natural pigment craftsmanship is extraordinary.',
          timeLabel: '1h ago',
        ),
      ],
    ),
    CommunityPost(
      id: 'p2',
      author: 'Carlos Vega',
      category: 'Learning Experience',
      danceTag: 'Flamenco & Kathak',
      content:
          'Comparing Kathak tatkar with Flamenco zapateado in MOVIRA’s World Heritage section helped me finally nail my 12-beat compás heel strikes at 1.0x speed!',
      timeLabel: '5h ago',
      visibility: 'Public',
      likes: 31,
      isBookmarked: true,
      comments: [
        const CommunityComment(
          author: 'Ananya Rao',
          text: 'Try practicing at 0.75x in Video Studio first—it makes the heel transitions super clean.',
          timeLabel: '3h ago',
        ),
      ],
    ),
    CommunityPost(
      id: 'p3',
      author: 'Sofia Kovalenko',
      category: 'Discovery',
      danceTag: 'Ukrainian Hopak',
      content:
          'Just discovered that Hopak women’s rapid obertas turns use the exact same head-spotting technique as Rajasthani Ghoomar and Kathak chakkars!',
      timeLabel: '1d ago',
      visibility: 'Public',
      likes: 27,
    ),
  ];

  void _showGuidelinesDialog() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(
          'MOVIRA Community Guidelines',
          style: TextStyle(
            fontFamily: 'Cinzel',
            fontWeight: FontWeight.w700,
            color: MoviraColors.deepPurple,
          ),
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('1. Respect Cultural Origins: Credit states, countries, and artisan communities accurately.'),
            SizedBox(height: 8),
            Text('2. Share Verified Knowledge: Avoid inventing historical facts; reference trusted archives.'),
            SizedBox(height: 8),
            Text('3. Encouraging Feedback: Support learners at Beginner, Intermediate, and Advanced stages.'),
            SizedBox(height: 8),
            Text('4. Moderation & Safety: Report spam, disrespect, or inaccurate claims for instant review.'),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            style: FilledButton.styleFrom(backgroundColor: MoviraColors.deepPurple),
            child: const Text('I Agree'),
          ),
        ],
      ),
    );
  }

  void _openPrivacyControls() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 26),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Privacy & Moderation Controls',
                style: TextStyle(
                  fontFamily: 'Cinzel',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: MoviraColors.deepPurple,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Default Post Visibility',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: ['Public', 'Followers', 'Private'].map((v) {
                  return ChoiceChip(
                    label: Text(v),
                    selected: _defaultVisibility == v,
                    onSelected: (_) {
                      setState(() => _defaultVisibility = v);
                      setModal(() {});
                    },
                  );
                }).toList(),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: _allowComments,
                onChanged: (v) {
                  setState(() => _allowComments = v);
                  setModal(() {});
                },
                title: const Text('Allow Comments on My Posts',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: _hideReported,
                onChanged: (v) {
                  setState(() => _hideReported = v);
                  setModal(() {});
                },
                title: const Text('Auto-Hide Reported Content',
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                subtitle: const Text('Moderation safety filter'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _openCreatePost() async {
    if (widget.isGuest) {
      widget.onRequestAuth?.call();
      return;
    }
    final contentCtrl = TextEditingController();
    final tagCtrl = TextEditingController(text: 'Garba · Gujarat');
    var cat = 'Discovery';
    var vis = _defaultVisibility;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            20,
            20,
            MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Share with MOVIRA Community',
                style: TextStyle(
                  fontFamily: 'Cinzel',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: MoviraColors.deepPurple,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                children: ['Discovery', 'Cultural Knowledge', 'Learning Experience']
                    .map((c) => ChoiceChip(
                          label: Text(c, style: const TextStyle(fontSize: 11)),
                          selected: cat == c,
                          onSelected: (_) => setModal(() => cat = c),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: tagCtrl,
                decoration: const InputDecoration(
                  labelText: 'Dance / Region Tag',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: contentCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Share your discovery, cultural note, or practice tip…',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text('Visibility: ',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                  DropdownButton<String>(
                    value: vis,
                    items: ['Public', 'Followers', 'Private']
                        .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setModal(() => vis = v);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    final txt = contentCtrl.text.trim();
                    if (txt.isEmpty) return;
                    setState(() {
                      _posts.insert(
                        0,
                        CommunityPost(
                          id: 'p_${DateTime.now().millisecondsSinceEpoch}',
                          author: widget.userName,
                          category: cat,
                          danceTag: tagCtrl.text.trim().isEmpty
                              ? 'Folk Heritage'
                              : tagCtrl.text.trim(),
                          content: txt,
                          timeLabel: 'Just now',
                          visibility: vis,
                        ),
                      );
                    });
                    Navigator.pop(ctx);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: MoviraColors.deepPurple,
                  ),
                  child: const Text('Publish Post'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openComments(CommunityPost post) {
    final ctrl = TextEditingController();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => Padding(
          padding: EdgeInsets.fromLTRB(
            18,
            18,
            18,
            MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Comments (${post.comments.length})',
                style: const TextStyle(
                  fontFamily: 'Cinzel',
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: MoviraColors.deepPurple,
                ),
              ),
              const SizedBox(height: 10),
              if (post.comments.isEmpty)
                const Text(
                  'Be the first to share respectful feedback!',
                  style: TextStyle(fontSize: 12, color: MoviraColors.slateMuted),
                )
              else
                ...post.comments.map(
                  (c) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: MoviraColors.lavenderSoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${c.author} · ${c.timeLabel}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: MoviraColors.royalViolet,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(c.text, style: const TextStyle(fontSize: 12.5)),
                        ],
                      ),
                    ),
                  ),
                ),
              if (_allowComments) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: ctrl,
                        decoration: const InputDecoration(
                          hintText: 'Write a comment…',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filled(
                      onPressed: () {
                        final t = ctrl.text.trim();
                        if (t.isEmpty) return;
                        ctrl.clear();
                        setState(() {
                          post.comments.add(
                            CommunityComment(
                              author: widget.userName,
                              text: t,
                              timeLabel: 'Just now',
                            ),
                          );
                        });
                        setModal(() {});
                      },
                      style: IconButton.styleFrom(
                        backgroundColor: MoviraColors.deepPurple,
                      ),
                      icon: const Icon(Icons.send_rounded, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _reportPost(CommunityPost post) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Report Post'),
        content: const Text(
          'Flag this post for moderation review (cultural inaccuracy, spam, or disrespect)?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              setState(() => post.isReported = true);
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Post reported to MOVIRA moderation team'),
                ),
              );
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.redAccent),
            child: const Text('Report'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visible = _posts.where((p) {
      if (_hideReported && p.isReported) return false;
      if (_selectedFilter == 'Bookmarked') return p.isBookmarked;
      if (_selectedFilter != 'All' && p.category != _selectedFilter) return false;
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      appBar: AppBar(
        backgroundColor: MoviraColors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text(
          'MOVIRA Community',
          style: TextStyle(
            fontFamily: 'Cinzel',
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Community Guidelines',
            onPressed: _showGuidelinesDialog,
            icon: const Icon(Icons.gavel_rounded, color: Color(0xFFFDE68A)),
          ),
          IconButton(
            tooltip: 'Privacy & Moderation',
            onPressed: _openPrivacyControls,
            icon: const Icon(Icons.shield_rounded, color: Colors.white),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openCreatePost,
        backgroundColor: MoviraColors.deepPurple,
        foregroundColor: const Color(0xFFFDE68A),
        icon: const Icon(Icons.edit_rounded),
        label: const Text('Share Post'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 84),
        children: [
          // Guidelines Banner
          InkWell(
            onTap: _showGuidelinesDialog,
            borderRadius: BorderRadius.circular(18),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: MoviraColors.lavenderSoft,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: MoviraColors.borderTint),
              ),
              child: const Row(
                children: [
                  Icon(Icons.verified_user_rounded,
                      color: MoviraColors.royalViolet),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Community Guidelines & Moderation Active · Tap to review rules & privacy',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Filter Chips
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                'All',
                'Discovery',
                'Cultural Knowledge',
                'Learning Experience',
                'Bookmarked',
              ].map((f) {
                final active = _selectedFilter == f;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(f),
                    selected: active,
                    onSelected: (_) => setState(() => _selectedFilter = f),
                    selectedColor: MoviraColors.royalViolet,
                    backgroundColor: MoviraColors.lavenderSoft,
                    labelStyle: TextStyle(
                      color: active ? Colors.white : MoviraColors.deepPurple,
                      fontWeight: FontWeight.w700,
                      fontSize: 11.5,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 12),

          if (visible.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Text(
                'No community posts in this filter yet.',
                textAlign: TextAlign.center,
                style: TextStyle(color: MoviraColors.slateMuted),
              ),
            )
          else
            ...visible.map(
              (post) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: MoviraColors.borderTint),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 17,
                          backgroundColor: MoviraColors.deepPurple,
                          child: Text(
                            post.author[0].toUpperCase(),
                            style: const TextStyle(
                              color: Color(0xFFFDE68A),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                post.author,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13.5,
                                  color: MoviraColors.deepPurple,
                                ),
                              ),
                              Text(
                                '${post.timeLabel} · ${post.visibility}',
                                style: const TextStyle(
                                  fontSize: 10.5,
                                  color: MoviraColors.slateMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Report Post',
                          onPressed: () => _reportPost(post),
                          icon: const Icon(
                            Icons.flag_outlined,
                            size: 18,
                            color: MoviraColors.slateMuted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: MoviraColors.lavenderSoft,
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text(
                            post.category,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: MoviraColors.royalViolet,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF3C7),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: Text(
                            post.danceTag,
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF92400E),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      post.content,
                      style: const TextStyle(
                        fontSize: 13,
                        height: 1.42,
                        color: MoviraColors.deepPurple,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        TextButton.icon(
                          onPressed: () => setState(() {
                            post.isLiked = !post.isLiked;
                            post.likes += post.isLiked ? 1 : -1;
                          }),
                          icon: Icon(
                            post.isLiked
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            size: 17,
                            color: post.isLiked
                                ? Colors.redAccent
                                : MoviraColors.royalViolet,
                          ),
                          label: Text('${post.likes}'),
                        ),
                        TextButton.icon(
                          onPressed: () => _openComments(post),
                          icon: const Icon(Icons.chat_bubble_outline_rounded,
                              size: 17),
                          label: Text('${post.comments.length}'),
                        ),
                        const Spacer(),
                        IconButton(
                          tooltip: 'Bookmark Post',
                          onPressed: () => setState(
                            () => post.isBookmarked = !post.isBookmarked,
                          ),
                          icon: Icon(
                            post.isBookmarked
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            size: 19,
                            color: MoviraColors.royalViolet,
                          ),
                        ),
                        IconButton(
                          tooltip: 'Share Post',
                          onPressed: () => showMoviraShareSheet(
                            context,
                            MoviraSharePayload(
                              type: 'Cultural Fact',
                              title: post.danceTag,
                              subtitle: '${post.author}: ${post.content}',
                              deepLink: 'movira://community/${post.id}',
                              badgeText: post.category,
                            ),
                          ),
                          icon: const Icon(
                            Icons.share_rounded,
                            size: 19,
                            color: MoviraColors.royalViolet,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
