import 'package:flutter/material.dart';
import 'models/auth_state.dart';
import 'models/folk_dance.dart';
import 'screens/auth_screen.dart';
import 'screens/dance_detail_screen.dart';
import 'screens/discover_screen.dart';
import 'screens/global_search_screen.dart';
import 'screens/home_screen.dart';
import 'screens/indian_dances_screen.dart';
import 'screens/world_dances_screen.dart';
import 'screens/video_learning_screen.dart';
import 'screens/tutorial_hub_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/assistant_screen.dart';
import 'screens/progress_dashboard_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/community_screen.dart';
import 'screens/offline_learning_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/practice_screen.dart';
import 'screens/saved_profile_screens.dart';
import 'screens/splash_screen.dart';
import 'theme/movira_theme.dart';
import 'widgets/movira_widgets.dart';

void main() => runApp(const MoviraApp());

enum _EntryStage { splash, onboarding, auth, app }

class MoviraApp extends StatefulWidget {
  const MoviraApp({super.key});

  @override
  State<MoviraApp> createState() => _MoviraAppState();
}

class _MoviraAppState extends State<MoviraApp> {
  final MoviraAuthController _auth = MoviraAuthController();
  _EntryStage _stage = _EntryStage.splash;

  @override
  void dispose() {
    _auth.dispose();
    super.dispose();
  }

  void _openAuth() => setState(() => _stage = _EntryStage.auth);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MOVIRA',
      debugShowCheckedModeBanner: false,
      theme: MoviraTheme.light(),
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 420),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: switch (_stage) {
          _EntryStage.splash => MoviraSplashScreen(
              key: const ValueKey('splash'),
              onFinished: () => setState(() => _stage = _EntryStage.onboarding),
            ),
          _EntryStage.onboarding => MoviraOnboardingScreen(
              key: const ValueKey('onboarding'),
              onComplete: _openAuth,
            ),
          _EntryStage.auth => MoviraAuthScreen(
              key: const ValueKey('auth'),
              authController: _auth,
              onAuthenticated: () => setState(() => _stage = _EntryStage.app),
              onExploreAsGuest: () => setState(() => _stage = _EntryStage.app),
            ),
          _EntryStage.app => MoviraShell(
              key: const ValueKey('app'),
              authController: _auth,
              onRequestAuth: _openAuth,
            ),
        },
      ),
    );
  }
}

class MoviraShell extends StatefulWidget {
  const MoviraShell({
    super.key,
    required this.authController,
    required this.onRequestAuth,
  });

  final MoviraAuthController authController;
  final VoidCallback onRequestAuth;

  @override
  State<MoviraShell> createState() => _MoviraShellState();
}

class _MoviraShellState extends State<MoviraShell> {
  int _tab = 0;
  final Set<String> _saved = {'garba', 'flamenco'};
  final Set<String> _savedVideos = {'garba_v0', 'flamenco_v0'};
  final Map<String, int> _videoProgress = {'garba_v0': 68};
  final Map<String, Set<int>> _completedTutorialSteps = {
    'garba': {0},
  };
  final List<QuizScoreRecord> _quizScoreboard = [];
  final Set<String> _quizBadges = {};
  List<AssistantChatMessage> _assistantMessages = [];
  final Set<String> _exploredDanceIds = {'garba', 'flamenco', 'bhangra'};
  final Set<String> _offlineDownloadedIds = {'off_garba', 'off_flamenco'};
  bool _notificationsMasterEnabled = true;
  final Map<String, bool> _notificationPrefs = {
    'Daily': true,
    'Tutorial': true,
    'Discovery': true,
    'Quiz': true,
    'Event': true,
  };
  final List<MoviraNotificationItem> _notifications = [
    MoviraNotificationItem(
      id: 'n1',
      category: 'Daily',
      title: 'Daily Learning Reminder',
      message: 'Keep your 7-day streak alive with a 10-minute Garba or Lavani warm-up!',
      timeLabel: '6:30 PM',
    ),
    MoviraNotificationItem(
      id: 'n2',
      category: 'Tutorial',
      title: 'Unfinished Tutorial: Garba',
      message: 'You completed Step 1 of 4 — finish "Dodhiyu Pivot" next.',
      timeLabel: '2h ago',
    ),
    MoviraNotificationItem(
      id: 'n3',
      category: 'Discovery',
      title: 'New Folk Dance Discovery',
      message: 'Explore Kerala’s sacred Theyyam & Rajasthan’s UNESCO Kalbelia!',
      timeLabel: 'Today',
    ),
    MoviraNotificationItem(
      id: 'n4',
      category: 'Quiz',
      title: 'Quiz Challenge Ready',
      message: 'Test your knowledge in the Intermediate Folk Dance Quiz to unlock Heritage Master.',
      timeLabel: 'Today',
    ),
    MoviraNotificationItem(
      id: 'n5',
      category: 'Event',
      title: 'Cultural Event Highlight',
      message: 'Navratri & Merrie Monarch Festival folk showcases are featured in Video Studio.',
      timeLabel: 'This Week',
    ),
  ];

  bool _requireAccountFor(String feature) {
    if (widget.authController.isAuthenticated) return true;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 22, 22, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MoviraEmblem(size: 56),
            const SizedBox(height: 12),
            Text(
              'Sign in to $feature',
              style: const TextStyle(
                fontFamily: 'Cinzel',
                fontSize: 19,
                fontWeight: FontWeight.w700,
                color: MoviraColors.deepPurple,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'You can keep exploring basic folk dance stories as a guest, or create a free account to sync bookmarks and progress.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: MoviraColors.muted),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  widget.onRequestAuth();
                },
                style: FilledButton.styleFrom(
                  backgroundColor: MoviraColors.imperialViolet,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Sign In / Create Account'),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Keep Exploring as Guest'),
            ),
          ],
        ),
      ),
    );
    return false;
  }

  void _toggleSave(String id) {
    if (!_requireAccountFor('save dances')) return;
    setState(() {
      if (!_saved.add(id)) _saved.remove(id);
    });
  }

  void _openDetail(FolkDance dance) {
    setState(() => _exploredDanceIds.add(dance.id));
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviraDetailScreen(
          dance: dance,
          isSaved: _saved.contains(dance.id),
          onToggleSave: () => _toggleSave(dance.id),
          onStartPractice: () => _openPractice(dance),
          onOpenRelated: _openDetail,
        ),
      ),
    );
  }

  void _openPractice(FolkDance dance) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => MoviraPracticeScreen(dance: dance)),
    );
  }

  void _openGlobalSearch([String initialQuery = '']) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviraGlobalSearchScreen(
          initialQuery: initialQuery,
          onOpenDance: _openDetail,
        ),
      ),
    );
  }

  void _openIndianDances() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviraIndianDancesScreen(
          savedIds: _saved,
          onToggleSave: _toggleSave,
          onOpenDance: _openDetail,
        ),
      ),
    );
  }

  void _openWorldDances() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviraWorldDancesScreen(
          savedIds: _saved,
          onToggleSave: _toggleSave,
          onOpenDance: _openDetail,
        ),
      ),
    );
  }

  void _openVideoLearning([String? initialVideoId]) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviraVideoLearningScreen(
          savedVideoIds: _savedVideos,
          videoProgress: _videoProgress,
          initialVideoId: initialVideoId,
          onToggleBookmark: (vid) => setState(() {
            if (!_savedVideos.add(vid)) _savedVideos.remove(vid);
          }),
          onProgressChanged: (vid, sec) {
            _videoProgress[vid] = sec;
          },
        ),
      ),
    );
  }

  void _openTutorials() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviraTutorialHubScreen(
          completedSteps: _completedTutorialSteps,
          onToggleStepCompleted: (danceId, stepIdx) => setState(() {
            final set = _completedTutorialSteps.putIfAbsent(danceId, () => {});
            if (!set.add(stepIdx)) set.remove(stepIdx);
          }),
          onOpenVideoForDance: (vid) => _openVideoLearning(vid),
        ),
      ),
    );
  }

  void _openQuiz() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviraQuizScreen(
          scoreboard: _quizScoreboard,
          unlockedBadges: _quizBadges,
          onQuizCompleted: (record, newBadges) => setState(() {
            _quizScoreboard.insert(0, record);
            _quizBadges.addAll(newBadges);
          }),
        ),
      ),
    );
  }

  void _openAssistant() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviraAssistantScreen(
          messages: _assistantMessages,
          onMessagesChanged: (msgs) =>
              setState(() => _assistantMessages = msgs),
          onOpenDance: _openDetail,
          onOpenTutorials: _openTutorials,
          onOpenQuiz: _openQuiz,
        ),
      ),
    );
  }

  void _openProgressDashboard() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviraProgressDashboardScreen(
          exploredDanceIds: _exploredDanceIds,
          completedTutorialSteps: _completedTutorialSteps,
          videoProgress: _videoProgress,
          quizScoreboard: _quizScoreboard,
          unlockedBadges: _quizBadges,
          streakDays: 7,
          onOpenDance: _openDetail,
          onOpenTutorials: _openTutorials,
          onOpenQuiz: _openQuiz,
        ),
      ),
    );
  }

  void _openNotifications() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviraNotificationCenterScreen(
          notifications: _notifications,
          preferences: _notificationPrefs,
          masterEnabled: _notificationsMasterEnabled,
          onMasterChanged: (v) =>
              setState(() => _notificationsMasterEnabled = v),
          onPreferenceChanged: (cat, v) =>
              setState(() => _notificationPrefs[cat] = v),
          onMarkAllRead: () => setState(() {
            for (final n in _notifications) {
              n.isRead = true;
            }
          }),
          onNotificationTap: (n) {
            if (n.category == 'Tutorial') {
              _openTutorials();
            } else if (n.category == 'Quiz') {
              _openQuiz();
            } else if (n.category == 'Discovery') {
              _openIndianDances();
            } else if (n.category == 'Event') {
              _openVideoLearning();
            }
          },
        ),
      ),
    );
  }

  void _openCommunity() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviraCommunityScreen(
          userName: widget.authController.user.name,
          isGuest: !widget.authController.isAuthenticated,
          onRequestAuth: widget.onRequestAuth,
        ),
      ),
    );
  }

  void _openOfflineLearning() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MoviraOfflineLearningScreen(
          downloadedIds: _offlineDownloadedIds,
          onToggleDownload: (id) => setState(() {
            if (!_offlineDownloadedIds.add(id)) {
              _offlineDownloadedIds.remove(id);
            }
          }),
          onOpenDance: _openDetail,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      MoviraHomeScreen(
        savedIds: _saved,
        onToggleSave: _toggleSave,
        onOpenDance: _openDetail,
        onOpenDiscover: () => setState(() => _tab = 1),
        onOpenPractice: _openPractice,
        onOpenGlobalSearch: () => _openGlobalSearch(),
        onOpenIndianDances: _openIndianDances,
        onOpenWorldDances: _openWorldDances,
        onOpenVideoLearning: _openVideoLearning,
        onOpenTutorials: _openTutorials,
        onOpenQuiz: _openQuiz,
        onOpenAssistant: _openAssistant,
        onOpenProgress: _openProgressDashboard,
        onOpenNotifications: _openNotifications,
        onOpenCommunity: _openCommunity,
        onOpenOffline: _openOfflineLearning,
        userName: widget.authController.user.name,
        isGuest: !widget.authController.isAuthenticated,
        onRequestAuth: widget.onRequestAuth,
      ),
      MoviraDiscoverScreen(onOpenDance: _openDetail),
      MoviraSavedScreen(
        savedIds: _saved,
        onOpenDance: _openDetail,
        isGuest: !widget.authController.isAuthenticated,
        userEmail: widget.authController.user.email,
        onRequestAuth: widget.onRequestAuth,
      ),
      MoviraProfileScreen(
        authController: widget.authController,
        onRequestAuth: widget.onRequestAuth,
        completedTutorialCount: _completedTutorialSteps.values
            .fold(0, (s, set) => s + set.length),
        savedCollectionCount: 2,
        quizBestScore: _quizScoreboard.isEmpty
            ? 0
            : _quizScoreboard
                .map((r) => r.score)
                .reduce((a, b) => a > b ? a : b),
        achievements: _quizBadges,
        onOpenCollections: () => setState(() => _tab = 2),
      ),
    ];

    return Scaffold(
      extendBody: true,
      body: IndexedStack(index: _tab, children: pages),
      bottomNavigationBar: MoviraBottomNav(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
      ),
    );
  }
}
