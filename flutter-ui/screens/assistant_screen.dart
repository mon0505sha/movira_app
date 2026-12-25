import 'package:flutter/material.dart';
import '../models/folk_dance.dart';
import '../theme/movira_theme.dart';
import '../widgets/movira_widgets.dart';
import 'quiz_screen.dart';

class AssistantChatMessage {
  const AssistantChatMessage({
    required this.isUser,
    required this.text,
    this.sourceLabel,
    this.suggestedDance,
    this.quizQuestion,
  });

  final bool isUser;
  final String text;
  final String? sourceLabel;
  final FolkDance? suggestedDance;
  final QuizQuestion? quizQuestion;
}

/// Grounded AI-Powered MOVIRA Learning Assistant:
/// - Answers strictly from MOVIRA's verified cultural archive (kMoviraDances & kMoviraQuizBank)
///   and never fabricates historical or cultural facts.
/// - Supports questions on folk dances, cultural traditions, costumes, instruments & history,
///   plus personalized learning suggestions and interactive quiz questions.
class MoviraAssistantScreen extends StatefulWidget {
  const MoviraAssistantScreen({
    super.key,
    required this.messages,
    required this.onMessagesChanged,
    this.onOpenDance,
    this.onOpenTutorials,
    this.onOpenQuiz,
  });

  final List<AssistantChatMessage> messages;
  final ValueChanged<List<AssistantChatMessage>> onMessagesChanged;
  final ValueChanged<FolkDance>? onOpenDance;
  final VoidCallback? onOpenTutorials;
  final VoidCallback? onOpenQuiz;

  @override
  State<MoviraAssistantScreen> createState() => _MoviraAssistantScreenState();
}

class _MoviraAssistantScreenState extends State<MoviraAssistantScreen> {
  final TextEditingController _ctrl = TextEditingController();
  final ScrollController _scroll = ScrollController();

  static const List<String> _suggestedPrompts = [
    'Tell me about Garba history',
    'What instruments are used in Bihu?',
    'Describe Lavani costume',
    'Compare Kathak & Flamenco',
    'Suggest a beginner dance to learn',
    'Give me a folk dance quiz question',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.messages.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onMessagesChanged([
          const AssistantChatMessage(
            isUser: false,
            text:
                'Namaste! I am the MOVIRA Learning Assistant. Ask me about any folk dance, '
                'its history, traditional costumes, instruments, cultural traditions, '
                'learning suggestions, or a practice quiz question. All answers use '
                'verified cultural reference material.',
            sourceLabel: 'MOVIRA Verified Cultural Archive',
          ),
        ]);
      });
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  FolkDance? _findMatchingDance(String q) {
    final lower = q.toLowerCase();
    for (final d in kMoviraDances) {
      if (lower.contains(d.name.toLowerCase()) ||
          lower.contains(d.id.replaceAll('_', ' ')) ||
          lower.contains(d.country.toLowerCase()) ||
          lower.contains(d.state.toLowerCase())) {
        return d;
      }
    }
    return null;
  }

  AssistantChatMessage _buildGroundedReply(String query) {
    final q = query.trim().toLowerCase();

    // 1. Quiz question request
    if (q.contains('quiz') || q.contains('question') || q.contains('test me')) {
      final idx = widget.messages.length % kMoviraQuizBank.length;
      final item = kMoviraQuizBank[idx];
      return AssistantChatMessage(
        isUser: false,
        text:
            'Here is a ${item.level} quiz question (${item.topic}):\n\n'
            '${item.question}\n'
            '• A: ${item.options[0]}\n'
            '• B: ${item.options[1]}\n'
            '• C: ${item.options[2]}\n'
            '• D: ${item.options[3]}\n\n'
            'Answer: ${item.options[item.correctIndex]} — ${item.explanation}',
        sourceLabel: 'MOVIRA Verified Quiz Bank · ${item.level}',
        quizQuestion: item,
      );
    }

    // 2. Learning suggestion request
    if (q.contains('suggest') ||
        q.contains('recommend') ||
        q.contains('beginner') ||
        q.contains('intermediate') ||
        q.contains('advanced') ||
        q.contains('learn next')) {
      final level = q.contains('advanced')
          ? 'Advanced'
          : q.contains('intermediate')
              ? 'Intermediate'
              : 'Beginner';
      final picks = kMoviraDances.where((d) => d.level == level).take(3).toList();
      final pick = picks.first;
      return AssistantChatMessage(
        isUser: false,
        text:
            'Learning Suggestion ($level Level):\n'
            'Start with ${picks.map((d) => "${d.name} (${d.country})").join(", ")}.\n\n'
            'Recommended First Step in ${pick.name}: "${pick.steps.first.title}" — '
            '${pick.steps.first.description} Practice at ${pick.bpm} BPM with ${pick.music}.',
        sourceLabel: 'MOVIRA Curriculum · Verified Reference',
        suggestedDance: pick,
      );
    }

    // 3. Kathak cultural comparison
    if (q.contains('kathak')) {
      final bridged =
          kMoviraDances.where((d) => d.kathakComparison != null).take(3).toList();
      return AssistantChatMessage(
        isUser: false,
        text:
            'Kathak Cultural Bridges (Verified Reference):\n\n'
            '${bridged.map((d) => "• ${d.name} (${d.country}): ${d.kathakComparison}").join("\n\n")}',
        sourceLabel: 'MOVIRA Comparative Heritage Archive',
        suggestedDance: bridged.isNotEmpty ? bridged.first : null,
      );
    }

    // 4. Specific dance / state / country lookup
    final dance = _findMatchingDance(q);
    if (dance != null) {
      if (q.contains('costume') || q.contains('dress') || q.contains('wear') || q.contains('attire')) {
        return AssistantChatMessage(
          isUser: false,
          text:
              '${dance.name} Costume (${dance.origin}):\n'
              '${dance.costumeDetails}',
          sourceLabel: 'Verified Cultural Reference · ${dance.country}',
          suggestedDance: dance,
        );
      }
      if (q.contains('instrument') || q.contains('music') || q.contains('drum') || q.contains('song')) {
        return AssistantChatMessage(
          isUser: false,
          text:
              '${dance.name} Instruments & Music:\n'
              'Instruments: ${dance.instruments.join(", ")}.\n\n'
              'Musical Note: ${dance.musicNote}',
          sourceLabel: 'Verified Cultural Reference · ${dance.country}',
          suggestedDance: dance,
        );
      }
      if (q.contains('history') || q.contains('origin') || q.contains('unesco') || q.contains('tradition')) {
        return AssistantChatMessage(
          isUser: false,
          text:
              '${dance.name} History & Cultural Significance (${dance.origin}):\n'
              '${dance.history}\n\n'
              'Significance: ${dance.culturalSignificance}',
          sourceLabel: 'Verified Cultural Reference · ${dance.country}',
          suggestedDance: dance,
        );
      }
      return AssistantChatMessage(
        isUser: false,
        text:
            '${dance.countryFlag} ${dance.name} (${dance.origin} · ${dance.level}):\n'
            '${dance.story}\n\n'
            '• Costume: ${dance.costume}\n'
            '• Instruments: ${dance.instruments.join(", ")}\n'
            '• Key Fact: ${dance.interestingFacts.first}',
        sourceLabel: 'MOVIRA Verified Cultural Archive · ${dance.country}',
        suggestedDance: dance,
      );
    }

    // 5. Honest fallback (no invented facts)
    return const AssistantChatMessage(
      isUser: false,
      text:
          'I only share verified cultural facts from MOVIRA’s reference archive and will not guess details I do not have.\n\n'
          'Try asking about Garba, Bhangra, Lavani, Bihu, Kalbelia, Theyyam, Kummi, Flamenco, Irish Dance, Hula, Tango, Hopak, or Dragon Dance—or ask for a learning suggestion or quiz question!',
      sourceLabel: 'MOVIRA Grounded Reference Guardrail',
    );
  }

  void _sendPrompt(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    _ctrl.clear();
    final updated = [
      ...widget.messages,
      AssistantChatMessage(isUser: true, text: trimmed),
      _buildGroundedReply(trimmed),
    ];
    widget.onMessagesChanged(updated);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _clearHistory() {
    widget.onMessagesChanged([
      const AssistantChatMessage(
        isUser: false,
        text:
            'Conversation cleared. Ask me anything about folk dances, history, costumes, instruments, or request a quiz question!',
        sourceLabel: 'MOVIRA Verified Cultural Archive',
      ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MoviraColors.pureWhite,
      appBar: AppBar(
        backgroundColor: MoviraColors.deepPurple,
        foregroundColor: Colors.white,
        title: const Text(
          'MOVIRA AI Assistant',
          style: TextStyle(
            fontFamily: 'Cinzel',
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Clear Conversation',
            onPressed: _clearHistory,
            icon: const Icon(Icons.delete_outline_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          // Grounded Reference Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: MoviraColors.lavenderSoft,
            child: const Row(
              children: [
                Icon(
                  Icons.verified_rounded,
                  size: 16,
                  color: MoviraColors.royalViolet,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Grounded in verified cultural archives · No invented facts',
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

          // Suggested Questions Strip
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              scrollDirection: Axis.horizontal,
              itemCount: _suggestedPrompts.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => ActionChip(
                label: Text(
                  _suggestedPrompts[i],
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: MoviraColors.deepPurple,
                  ),
                ),
                backgroundColor: Colors.white,
                side: const BorderSide(color: MoviraColors.borderTint),
                onPressed: () => _sendPrompt(_suggestedPrompts[i]),
              ),
            ),
          ),

          // Chat History
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              itemCount: widget.messages.length,
              itemBuilder: (_, i) {
                final m = widget.messages[i];
                return Align(
                  alignment:
                      m.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.82,
                    ),
                    padding: const EdgeInsets.all(13),
                    decoration: BoxDecoration(
                      gradient: m.isUser ? MoviraColors.heroGradient : null,
                      color: m.isUser ? null : MoviraColors.lavenderSoft,
                      borderRadius: BorderRadius.circular(18),
                      border: m.isUser
                          ? null
                          : Border.all(color: MoviraColors.borderTint),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!m.isUser)
                          Row(
                            children: [
                              const MoviraEmblem(size: 20),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  m.sourceLabel ?? 'MOVIRA Reference',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    color: MoviraColors.royalViolet,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        if (!m.isUser) const SizedBox(height: 6),
                        Text(
                          m.text,
                          style: TextStyle(
                            color: m.isUser
                                ? Colors.white
                                : MoviraColors.deepPurple,
                            fontSize: 13,
                            height: 1.42,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        if (m.suggestedDance != null &&
                            widget.onOpenDance != null) ...[
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 6,
                            children: [
                              ActionChip(
                                label: Text(
                                  'Open ${m.suggestedDance!.name} Guide →',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                onPressed: () =>
                                    widget.onOpenDance!(m.suggestedDance!),
                              ),
                              if (widget.onOpenTutorials != null)
                                ActionChip(
                                  label: const Text(
                                    'Practice Steps →',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  onPressed: widget.onOpenTutorials,
                                ),
                            ],
                          ),
                        ],
                        if (m.quizQuestion != null &&
                            widget.onOpenQuiz != null) ...[
                          const SizedBox(height: 8),
                          ActionChip(
                            label: const Text(
                              'Open Full Timed Quiz →',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            onPressed: widget.onOpenQuiz,
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Input Bar
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: MoviraColors.borderTint),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: MoviraColors.lavenderSoft,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: MoviraColors.borderTint),
                      ),
                      child: TextField(
                        controller: _ctrl,
                        onSubmitted: _sendPrompt,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText:
                              'Ask about dances, costumes, instruments, history…',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: MoviraColors.deepPurple,
                    child: IconButton(
                      onPressed: () => _sendPrompt(_ctrl.text),
                      icon: const Icon(
                        Icons.send_rounded,
                        color: Color(0xFFFDE68A),
                        size: 20,
                      ),
                    ),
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
