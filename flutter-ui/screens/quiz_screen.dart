import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_share_sheet.dart';

class QuizQuestion {
  const QuizQuestion({
    required this.level,
    required this.topic,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String level;
  /// 'History' | 'States & Countries' | 'Costumes' | 'Instruments' | 'Cultural Traditions'
  final String topic;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class QuizScoreRecord {
  const QuizScoreRecord({
    required this.level,
    required this.score,
    required this.correctCount,
    required this.totalCount,
    required this.bestStreak,
    required this.timestampLabel,
  });

  final String level;
  final int score;
  final int correctCount;
  final int totalCount;
  final int bestStreak;
  final String timestampLabel;
}

const List<QuizQuestion> kMoviraQuizBank = [
  // BEGINNER
  QuizQuestion(
    level: 'Beginner',
    topic: 'States & Countries',
    question: 'Which Indian state is the birthplace of Garba and Dandiya Raas?',
    options: ['Punjab', 'Gujarat', 'Rajasthan', 'Maharashtra'],
    correctIndex: 1,
    explanation:
        'Garba and Dandiya Raas originate from Gujarat and are celebrated across nine sacred nights of Navratri.',
  ),
  QuizQuestion(
    level: 'Beginner',
    topic: 'Costumes',
    question: 'What traditional nine-yard saree is worn by Lavani performers in Maharashtra?',
    options: ['Pheran', 'Nauvari Saree', 'Chaniya Choli', 'Mekhela Chador'],
    correctIndex: 1,
    explanation:
        'Lavani dancers drape the iconic nine-yard Nauvari (Kashta) saree, paired with heavy ghungroo ankle bells.',
  ),
  QuizQuestion(
    level: 'Beginner',
    topic: 'Instruments',
    question: 'Which double-headed barrel drum drives the high-energy harvest dance Bhangra?',
    options: ['Dhol', 'Bandoneón', 'Ipu Heke', 'Mijwiz'],
    correctIndex: 0,
    explanation:
        'The booming Dhol sets the infectious 8-beat pulse for Punjab’s Bhangra during Vaisakhi.',
  ),
  QuizQuestion(
    level: 'Beginner',
    topic: 'States & Countries',
    question: 'Hula is the sacred storytelling dance tradition of which region?',
    options: ['New Zealand', 'Hawaiian Islands (USA)', 'Ireland', 'Lebanon'],
    correctIndex: 1,
    explanation:
        'Hula originated in the Hawaiian Islands as living oral history expressed through hand gestures (lima) and chant.',
  ),
  QuizQuestion(
    level: 'Beginner',
    topic: 'Cultural Traditions',
    question: 'During which Assamese spring festival is the Bihu folk dance performed?',
    options: ['Onam', 'Bohag (Rongali) Bihu', 'Pongal', 'Ganeshotsav'],
    correctIndex: 1,
    explanation:
        'Bohag Bihu marks the Assamese New Year and spring harvest along the Brahmaputra valley.',
  ),
  QuizQuestion(
    level: 'Beginner',
    topic: 'History',
    question: 'What does the Sanskrit word "Garbha Deep" behind Garba refer to?',
    options: [
      'A pair of bamboo sticks',
      'A lamp inside a perforated clay pot',
      'A royal palace courtyard',
      'A brass temple bell',
    ],
    correctIndex: 1,
    explanation:
        'Garba dancers circle a glowing clay pot lamp ("garbha deep") symbolizing cosmic energy and unity.',
  ),

  // INTERMEDIATE
  QuizQuestion(
    level: 'Intermediate',
    topic: 'Instruments',
    question: 'Which buffalo-horn wind instrument is signature to Assam’s Bihu dance?',
    options: ['Pepa', 'Poongi', 'Bandura', 'Bodhrán'],
    correctIndex: 0,
    explanation:
        'The Pepa (carved from buffalo horn) and Gogona (bamboo jaw harp) create Bihu’s unmistakable springtime timbre.',
  ),
  QuizQuestion(
    level: 'Intermediate',
    topic: 'States & Countries',
    question: 'Kalbelia, inscribed by UNESCO in 2010, comes from which Indian state?',
    options: ['Kerala', 'Rajasthan', 'Karnataka', 'West Bengal'],
    correctIndex: 1,
    explanation:
        'Kalbelia is performed by the nomadic snake-charmer community of Rajasthan’s Thar Desert.',
  ),
  QuizQuestion(
    level: 'Intermediate',
    topic: 'Costumes',
    question: 'What traditional footwear helps Irish stepdancers produce crisp audible rhythms?',
    options: [
      'Leather Ghillies (soft shoes)',
      'Fiberglass-tipped Hard Shoes',
      'Taconeo nailed heels',
      'Red Cossack boots',
    ],
    correctIndex: 1,
    explanation:
        'Irish hard shoes use fiberglass tips and heels to amplify rapid treble clicks over fiddles and bodhrán.',
  ),
  QuizQuestion(
    level: 'Intermediate',
    topic: 'History',
    question: 'Which 1994 Eurovision interval act brought Irish stepdance to global fame?',
    options: ['Celtic Tiger', 'Riverdance', 'Lord of the Rings', 'Highland Fling'],
    correctIndex: 1,
    explanation:
        'Riverdance debuted at Eurovision 1994 in Dublin and sparked a worldwide renaissance in Irish dance.',
  ),
  QuizQuestion(
    level: 'Intermediate',
    topic: 'Cultural Traditions',
    question: 'In Tamil Nadu’s Kummi, what replaces musical instruments in traditional circles?',
    options: [
      'Synchronized hand claps & folk songs',
      'Bamboo poles',
      'Giant war drums',
      'Accordions',
    ],
    correctIndex: 0,
    explanation:
        'Kummi is one of South India’s oldest circle dances, driven purely by rhythmic hand claps and lyrical chorus.',
  ),
  QuizQuestion(
    level: 'Intermediate',
    topic: 'Instruments',
    question: 'Which accordion-family instrument gives Argentine Tango its melancholic voice?',
    options: ['Bandoneón', 'Harmonium', 'Uilleann Pipes', 'Sopilka'],
    correctIndex: 0,
    explanation:
        'The Bandoneón leads Buenos Aires milongas and tango orchestras with expressive breathing phrases.',
  ),

  // ADVANCED
  QuizQuestion(
    level: 'Advanced',
    topic: 'History',
    question: 'Which 16th-century warrior community originated the athletic Ukrainian Hopak?',
    options: [
      'Zaporozhian Cossacks',
      'Andalusian Gitanos',
      'Kuruba Shepherds',
      'Han Dynasty Scholars',
    ],
    correctIndex: 0,
    explanation:
        'Hopak began as a celebratory victory dance among Zaporozhian Cossacks along the Dnipro River.',
  ),
  QuizQuestion(
    level: 'Advanced',
    topic: 'Cultural Traditions',
    question: 'In Argentine social milongas, what is the "cabeceo"?',
    options: [
      'A rapid figure-eight foot sweep',
      'Inviting a partner with eye contact & a subtle nod',
      'A 12-beat guitar strum',
      'A ceremonial lei exchange',
    ],
    correctIndex: 1,
    explanation:
        'The cabeceo is a respectful unspoken invitation via eye contact and a slight nod across the milonga floor.',
  ),
  QuizQuestion(
    level: 'Advanced',
    topic: 'States & Countries',
    question: 'Which UNESCO-recognized Levantine line dance originated on village mud rooftops?',
    options: ['Dabke (Lebanon & Levant)', 'Rouf (Kashmir)', 'Fugdi (Goa)', 'Ceilidh (Scotland)'],
    correctIndex: 0,
    explanation:
        'Dabke ("stomping of the feet") began when villagers linked shoulders to pack mud roofs before winter rains.',
  ),
  QuizQuestion(
    level: 'Advanced',
    topic: 'Costumes',
    question: 'What is the woven flax skirt worn by Māori Kapa Haka performers called?',
    options: ['Piupiu', 'Plakhta', 'Pavadai', 'Paʻu'],
    correctIndex: 0,
    explanation:
        'The dried, dyed flax strands of the Piupiu rattle percussively with every takahi foot stomp.',
  ),
  QuizQuestion(
    level: 'Advanced',
    topic: 'Instruments',
    question: 'Which percussive instruments accompany Kerala’s ritual Theyyam?',
    options: [
      'Chenda, Elathalam & Kuzhal',
      'Dholak, Manjira & Algoza',
      'Bandura, Bubon & Violin',
      'Tanggu & Suona',
    ],
    correctIndex: 0,
    explanation:
        'The thunderous Chenda drum, brass Elathalam cymbals, and Kuzhal wind pipe summon Theyyam’s sacred energy.',
  ),
  QuizQuestion(
    level: 'Advanced',
    topic: 'History',
    question: 'Which Indian classical tradition shares Romani rhythmic roots with Spanish Flamenco?',
    options: ['Kathak', 'Manipuri', 'Sattriya', 'Odissi'],
    correctIndex: 0,
    explanation:
        'Historians connect North Indian Kathak’s percussive footwork (tatkar) and spins (chakkars) with Flamenco zapateado and giros.',
  ),
];

/// Interactive Folk Dance Quiz Section with:
/// - Beginner, Intermediate & Advanced levels
/// - Per-question countdown timer
/// - Multiple-choice questions on History, States/Countries, Costumes, Instruments & Traditions
/// - Instant Explanations, Scoreboard & Achievement Badges
class MoviraQuizScreen extends StatefulWidget {
  const MoviraQuizScreen({
    super.key,
    required this.scoreboard,
    required this.unlockedBadges,
    required this.onQuizCompleted,
  });

  final List<QuizScoreRecord> scoreboard;
  final Set<String> unlockedBadges;
  final void Function(QuizScoreRecord record, Set<String> newBadges)
      onQuizCompleted;

  @override
  State<MoviraQuizScreen> createState() => _MoviraQuizScreenState();
}

class _MoviraQuizScreenState extends State<MoviraQuizScreen> {
  String _selectedLevel = 'Beginner';
  bool _inQuiz = false;
  bool _showSummary = false;

  late List<QuizQuestion> _questions;
  int _qIndex = 0;
  int? _selectedOption;
  bool _timedOut = false;

  int _score = 0;
  int _correctCount = 0;
  int _streak = 0;
  int _bestStreak = 0;
  int _secondsLeft = 25;
  int _totalSecondsSaved = 0;
  Timer? _timer;

  static const List<String> _levels = [
    'Beginner',
    'Intermediate',
    'Advanced',
  ];

  static const Map<String, int> _secondsByLevel = {
    'Beginner': 25,
    'Intermediate': 20,
    'Advanced': 15,
  };

  static const List<Map<String, String>> _badgeCatalog = [
    {
      'id': 'first_quiz',
      'icon': '🌱',
      'title': 'First Step Scholar',
      'desc': 'Complete your first folk dance quiz',
    },
    {
      'id': 'rhythm_streak',
      'icon': '🔥',
      'title': 'Rhythm Streak',
      'desc': 'Answer 3+ questions right in a row',
    },
    {
      'id': 'heritage_master',
      'icon': '🏆',
      'title': 'Heritage Master',
      'desc': 'Score 80%+ accuracy on any level',
    },
    {
      'id': 'speed_virtuoso',
      'icon': '⚡',
      'title': 'Speed Virtuoso',
      'desc': 'Average 10+ seconds left per question',
    },
    {
      'id': 'grand_sage',
      'icon': '👑',
      'title': 'Grand Cultural Sage',
      'desc': 'Conquer the Advanced level with 80%+',
    },
  ];

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startQuiz(String level) {
    _timer?.cancel();
    setState(() {
      _selectedLevel = level;
      _questions = kMoviraQuizBank.where((q) => q.level == level).toList();
      _qIndex = 0;
      _selectedOption = null;
      _timedOut = false;
      _score = 0;
      _correctCount = 0;
      _streak = 0;
      _bestStreak = 0;
      _totalSecondsSaved = 0;
      _secondsLeft = _secondsByLevel[level] ?? 20;
      _inQuiz = true;
      _showSummary = false;
    });
    _startQuestionTimer();
  }

  void _startQuestionTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || !_inQuiz || _selectedOption != null || _timedOut) return;
      if (_secondsLeft <= 1) {
        _timer?.cancel();
        setState(() {
          _secondsLeft = 0;
          _timedOut = true;
          _streak = 0;
        });
      } else {
        setState(() => _secondsLeft -= 1);
      }
    });
  }

  void _answerQuestion(int idx) {
    if (_selectedOption != null || _timedOut) return;
    _timer?.cancel();
    final q = _questions[_qIndex];
    final isRight = idx == q.correctIndex;
    setState(() {
      _selectedOption = idx;
      if (isRight) {
        _correctCount += 1;
        _streak += 1;
        if (_streak > _bestStreak) _bestStreak = _streak;
        _totalSecondsSaved += _secondsLeft;
        _score += 100 + (_secondsLeft * 4) + (_streak * 15);
      } else {
        _streak = 0;
      }
    });
  }

  void _nextQuestion() {
    if (_qIndex + 1 < _questions.length) {
      setState(() {
        _qIndex += 1;
        _selectedOption = null;
        _timedOut = false;
        _secondsLeft = _secondsByLevel[_selectedLevel] ?? 20;
      });
      _startQuestionTimer();
    } else {
      _finishQuiz();
    }
  }

  void _finishQuiz() {
    _timer?.cancel();
    final accuracy = _questions.isEmpty ? 0 : _correctCount / _questions.length;
    final avgSaved =
        _questions.isEmpty ? 0 : _totalSecondsSaved / _questions.length;

    final earned = <String>{'first_quiz'};
    if (_bestStreak >= 3) earned.add('rhythm_streak');
    if (accuracy >= 0.8) earned.add('heritage_master');
    if (avgSaved >= 10) earned.add('speed_virtuoso');
    if (_selectedLevel == 'Advanced' && accuracy >= 0.8) {
      earned.add('grand_sage');
    }

    final record = QuizScoreRecord(
      level: _selectedLevel,
      score: _score,
      correctCount: _correctCount,
      totalCount: _questions.length,
      bestStreak: _bestStreak,
      timestampLabel: 'Just now',
    );
    widget.onQuizCompleted(record, earned);

    setState(() {
      _inQuiz = false;
      _showSummary = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      appBar: AppBar(
        backgroundColor: MoviraColors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text(
          'Folk Dance Quiz',
          style: TextStyle(
            fontFamily: 'Cinzel',
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: _inQuiz
          ? _buildActiveQuiz()
          : _showSummary
              ? _buildSummaryView()
              : _buildLobbyView(),
    );
  }

  Widget _buildLobbyView() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 32),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: MoviraColors.heroGradient,
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CULTURAL CHALLENGE',
                style: TextStyle(
                  color: Color(0xFFFDE68A),
                  fontSize: 10.5,
                  letterSpacing: 1.1,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Test Your Folk Dance Mastery',
                style: TextStyle(
                  fontFamily: 'Cinzel',
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'History, States, Countries, Costumes, Instruments & Traditions with timed rounds.',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        const Text(
          'Choose Difficulty Level',
          style: TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w800,
            color: MoviraColors.deepPurple,
          ),
        ),
        const SizedBox(height: 10),
        ..._levels.map((lvl) {
          final secs = _secondsByLevel[lvl] ?? 20;
          final count = kMoviraQuizBank.where((q) => q.level == lvl).length;
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: MoviraColors.lavenderSoft,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: MoviraColors.borderTint),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: MoviraColors.royalViolet,
                  foregroundColor: const Color(0xFFFDE68A),
                  child: Text(
                    lvl[0],
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$lvl Level',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: MoviraColors.deepPurple,
                        ),
                      ),
                      Text(
                        '$count Questions · ${secs}s Timer · Instant Explanations',
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: MoviraColors.slateMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                FilledButton(
                  onPressed: () => _startQuiz(lvl),
                  style: FilledButton.styleFrom(
                    backgroundColor: MoviraColors.deepPurple,
                  ),
                  child: const Text('Start'),
                ),
              ],
            ),
          );
        }),

        const SizedBox(height: 14),
        const Text(
          'Achievement Badges',
          style: TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w800,
            color: MoviraColors.deepPurple,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _badgeCatalog.map((b) {
            final unlocked = widget.unlockedBadges.contains(b['id']);
            return Container(
              width: 162,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: unlocked ? const Color(0xFFFAF5FF) : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: unlocked
                      ? MoviraColors.royalViolet
                      : Colors.grey.shade300,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    unlocked ? b['icon']! : '🔒',
                    style: const TextStyle(fontSize: 22),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    b['title']!,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: unlocked
                          ? MoviraColors.deepPurple
                          : MoviraColors.slateMuted,
                    ),
                  ),
                  Text(
                    b['desc']!,
                    style: const TextStyle(
                      fontSize: 10.5,
                      color: MoviraColors.slateMuted,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),

        const SizedBox(height: 18),
        const Text(
          'Scoreboard',
          style: TextStyle(
            fontSize: 15.5,
            fontWeight: FontWeight.w800,
            color: MoviraColors.deepPurple,
          ),
        ),
        const SizedBox(height: 8),
        if (widget.scoreboard.isEmpty)
          const Text(
            'Complete a quiz round to post your first score!',
            style: TextStyle(fontSize: 12.5, color: MoviraColors.slateMuted),
          )
        else
          ...widget.scoreboard.take(6).map(
                (r) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: MoviraColors.borderTint),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: MoviraColors.lavenderSoft,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          r.level,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: MoviraColors.royalViolet,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          '${r.correctCount}/${r.totalCount} Correct · Streak ${r.bestStreak}',
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: MoviraColors.deepPurple,
                          ),
                        ),
                      ),
                      Text(
                        '${r.score} pts',
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: MoviraColors.royalViolet,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ],
    );
  }

  Widget _buildActiveQuiz() {
    final q = _questions[_qIndex];
    final answered = _selectedOption != null || _timedOut;
    final maxSec = _secondsByLevel[_selectedLevel] ?? 20;

    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 32),
      children: [
        // Top HUD: Level, Question Counter, Timer, Score
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: MoviraColors.lavenderSoft,
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text(
                '$_selectedLevel · Q${_qIndex + 1}/${_questions.length}',
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: MoviraColors.deepPurple,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: _secondsLeft <= 5
                    ? const Color(0xFFFEE2E2)
                    : const Color(0xFFFEF3C7),
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text(
                '⏱ ${_secondsLeft}s',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: _secondsLeft <= 5
                      ? const Color(0xFFB91C1C)
                      : const Color(0xFF92400E),
                ),
              ),
            ),
            const Spacer(),
            Text(
              '$_score pts · 🔥$_streak',
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: MoviraColors.royalViolet,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: _secondsLeft / maxSec,
            minHeight: 6,
            backgroundColor: MoviraColors.lavenderSoft,
            valueColor: AlwaysStoppedAnimation<Color>(
              _secondsLeft <= 5 ? Colors.redAccent : MoviraColors.royalViolet,
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Question Card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: MoviraColors.heroGradient,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(
                  q.topic.toUpperCase(),
                  style: const TextStyle(
                    color: Color(0xFFFDE68A),
                    fontSize: 10,
                    letterSpacing: 1.0,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                q.question,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16.5,
                  fontWeight: FontWeight.w700,
                  height: 1.38,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Options
        ...List.generate(q.options.length, (i) {
          final isCorrect = i == q.correctIndex;
          final isPicked = i == _selectedOption;
          Color bg = Colors.white;
          Color border = MoviraColors.borderTint;
          if (answered) {
            if (isCorrect) {
              bg = const Color(0xFFECFDF5);
              border = const Color(0xFF059669);
            } else if (isPicked) {
              bg = const Color(0xFFFEF2F2);
              border = const Color(0xFFDC2626);
            }
          }
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              onTap: answered ? null : () => _answerQuestion(i),
              borderRadius: BorderRadius.circular(16),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: border, width: 1.5),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 13,
                      backgroundColor: MoviraColors.lavenderSoft,
                      child: Text(
                        String.fromCharCode(65 + i),
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: MoviraColors.deepPurple,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        q.options[i],
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: MoviraColors.deepPurple,
                        ),
                      ),
                    ),
                    if (answered && isCorrect)
                      const Icon(Icons.check_circle_rounded,
                          color: Color(0xFF059669)),
                    if (answered && isPicked && !isCorrect)
                      const Icon(Icons.cancel_rounded,
                          color: Color(0xFFDC2626)),
                  ],
                ),
              ),
            ),
          );
        }),

        // Explanation & Next Button
        if (answered) ...[
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: MoviraColors.lavenderSoft,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: MoviraColors.borderTint),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _timedOut
                      ? 'TIME UP · EXPLANATION'
                      : (_selectedOption == q.correctIndex
                          ? 'CORRECT! · EXPLANATION'
                          : 'CULTURAL EXPLANATION'),
                  style: const TextStyle(
                    fontSize: 10.5,
                    letterSpacing: 0.9,
                    fontWeight: FontWeight.w800,
                    color: MoviraColors.royalViolet,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  q.explanation,
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    color: MoviraColors.deepPurple,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: _nextQuestion,
              style: FilledButton.styleFrom(
                backgroundColor: MoviraColors.deepPurple,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Text(
                _qIndex + 1 < _questions.length
                    ? 'Next Question →'
                    : 'View Scoreboard & Badges →',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSummaryView() {
    final pct = _questions.isEmpty
        ? 0
        : ((_correctCount / _questions.length) * 100).round();
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 32),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: MoviraColors.heroGradient,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              const Text('🏆', style: TextStyle(fontSize: 44)),
              const SizedBox(height: 6),
              Text(
                '$_selectedLevel Quiz Complete!',
                style: const TextStyle(
                  fontFamily: 'Cinzel',
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '$_score Points · $_correctCount/${_questions.length} ($pct%) · Best Streak $_bestStreak',
                style: const TextStyle(
                  color: Color(0xFFFDE68A),
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => showMoviraShareSheet(
              context,
              MoviraSharePayload(
                type: 'Quiz Result',
                title: '$_selectedLevel Quiz: $_score pts',
                subtitle:
                    'Scored $_correctCount/${_questions.length} ($pct%) with a $_bestStreak-question streak on MOVIRA!',
                deepLink: 'movira://quiz/${_selectedLevel.toLowerCase()}',
                badgeText: '🏆 $pct% ACCURACY',
              ),
            ),
            icon: const Icon(Icons.share_rounded),
            label: const Text('Share Quiz Result Card'),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => _showSummary = false),
                child: const Text('Scoreboard & Badges'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FilledButton(
                onPressed: () => _startQuiz(_selectedLevel),
                style: FilledButton.styleFrom(
                  backgroundColor: MoviraColors.deepPurple,
                ),
                child: const Text('Play Again'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
