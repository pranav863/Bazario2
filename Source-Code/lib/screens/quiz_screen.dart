import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/progress_provider.dart';
import '../theme/app_theme.dart';

class QuizQuestion {
  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    this.title = 'Historic Market Life Quiz',
  });

  final String title;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const List<QuizQuestion> _questions = [
    QuizQuestion(
      question: 'What role did shrenis (merchant guilds) play in historic Indian markets?',
      options: [
        'They enforced quality standards and shared travel risk',
        'They banned all long-distance trade',
        'They replaced farmers in every village',
        'They only traded sea shells',
      ],
      correctIndex: 0,
      explanation:
          'Shrenis acted as craft associations, credit networks, and quality regulators across regions.',
    ),
    QuizQuestion(
      question: 'What was a hundi in traditional Indian trading?',
      options: [
        'A type of silk brocade',
        'A written credit instrument or bill of exchange',
        'A ceremonial brass lamp',
        'A weekly rural vegetable cart',
      ],
      correctIndex: 1,
      explanation:
          'Hundis allowed merchants to deposit funds in one city and withdraw them safely in another.',
    ),
    QuizQuestion(
      question: 'How were historic weekly village markets in India commonly known?',
      options: ['Agoras', 'Sarais', 'Haats', 'Guilds'],
      correctIndex: 2,
      explanation:
          'Haats rotated weekly between neighboring villages so local goods could be easily exchanged.',
    ),
    QuizQuestion(
      question: 'Which spice was so valuable in ancient trade that it was nicknamed "black gold"?',
      options: ['Turmeric', 'Cardamom', 'Coriander', 'Black Pepper'],
      correctIndex: 3,
      explanation:
          'Black pepper from India’s Malabar Coast was one of the most sought-after ancient exports.',
    ),
    QuizQuestion(
      question: 'What helped coastal Indian traders plan long maritime voyages?',
      options: [
        'Seasonal monsoon winds',
        'Steam engines',
        'Telegraph lines',
        'Railway timetables',
      ],
      correctIndex: 0,
      explanation:
          'Merchants timed voyages with the predictable southwest and northeast monsoon winds.',
    ),
  ];

  int _currentIndex = 0;
  final Map<int, int> _selectedAnswers = {};
  bool _submitted = false;

  int get _score {
    var total = 0;
    for (var i = 0; i < _questions.length; i++) {
      if (_selectedAnswers[i] == _questions[i].correctIndex) {
        total++;
      }
    }
    return total;
  }

  void _restart() {
    setState(() {
      _currentIndex = 0;
      _selectedAnswers.clear();
      _submitted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;

    if (_submitted) {
      final score = _score;
      final total = _questions.length;
      final wrong = total - score;
      final percent = (score / total * 100).round();
      final performanceMessage = percent == 100
          ? 'Master Historian! You got every question right!'
          : percent >= 80
              ? 'Outstanding knowledge of historic market life!'
              : percent >= 50
                  ? 'Great effort! Review the answers below to learn more.'
                  : 'Keep exploring the heritage readings and try again.';

      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.emoji_events_rounded,
                        size: 64, color: accentGold),
                    const SizedBox(height: 12),
                    Text('Quiz Complete!', style: theme.textTheme.headlineMedium),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _ResultStat(
                          label: 'Score',
                          value: '$score/$total',
                          color: accentGold,
                        ),
                        _ResultStat(
                          label: 'Correct',
                          value: '$score',
                          color: theme.colorScheme.primary,
                        ),
                        _ResultStat(
                          label: 'Wrong',
                          value: '$wrong',
                          color: theme.colorScheme.error,
                        ),
                        _ResultStat(
                          label: 'Percent',
                          value: '$percent%',
                          color: theme.colorScheme.primary,
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Text(
                      performanceMessage,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: _restart,
                      icon: const Icon(Icons.replay_rounded),
                      label: const Text('Retake Quiz'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text('Answer Review', style: theme.textTheme.titleLarge),
            const SizedBox(height: 10),
            ...List.generate(_questions.length, (i) {
              final q = _questions[i];
              final picked = _selectedAnswers[i];
              final isCorrect = picked == q.correctIndex;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              isCorrect
                                  ? Icons.check_circle_rounded
                                  : Icons.cancel_rounded,
                              color: isCorrect
                                  ? theme.colorScheme.primary
                                  : theme.colorScheme.error,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Q${i + 1}. ${q.question}',
                                style: theme.textTheme.titleMedium,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Correct: ${q.options[q.correctIndex]}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          q.explanation,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      );
    }

    final question = _questions[_currentIndex];
    final selectedOption = _selectedAnswers[_currentIndex];
    final isLast = _currentIndex == _questions.length - 1;

    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          // Question navigation strip
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: List.generate(_questions.length, (i) {
                final isCurrent = i == _currentIndex;
                final isAnswered = _selectedAnswers.containsKey(i);
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text('Q${i + 1}'),
                    selected: isCurrent,
                    selectedColor: accentGold.withValues(alpha: 0.4),
                    avatar: isAnswered && !isCurrent
                        ? Icon(Icons.check_circle,
                            size: 16, color: theme.colorScheme.primary)
                        : null,
                    side: BorderSide(
                      color: isCurrent
                          ? accentGold
                          : isAnswered
                              ? theme.colorScheme.primary
                              : theme.colorScheme.outline,
                    ),
                    onSelected: (_) => setState(() => _currentIndex = i),
                  ),
                );
              }),
            ),
          ),

          // Question & options
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  'Question ${_currentIndex + 1} of ${_questions.length}',
                  style: theme.textTheme.labelLarge?.copyWith(color: accentGold),
                ),
                const SizedBox(height: 10),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      question.question,
                      style: theme.textTheme.titleLarge?.copyWith(height: 1.35),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ...List.generate(question.options.length, (optionIndex) {
                  final isSelected = selectedOption == optionIndex;
                  final letter = String.fromCharCode(65 + optionIndex);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(
                          color: isSelected
                              ? accentGold
                              : theme.colorScheme.outline,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: InkWell(
                        onTap: () => setState(
                          () => _selectedAnswers[_currentIndex] = optionIndex,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 14,
                                backgroundColor: isSelected
                                    ? accentGold
                                    : theme.colorScheme.primary
                                        .withValues(alpha: 0.12),
                                child: Text(
                                  letter,
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: isSelected
                                        ? HeritageColors.brown
                                        : theme.colorScheme.primary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  question.options[optionIndex],
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    fontWeight: isSelected
                                        ? FontWeight.w700
                                        : FontWeight.w400,
                                  ),
                                ),
                              ),
                              if (isSelected)
                                Icon(Icons.check_circle_rounded,
                                    color: theme.colorScheme.primary),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),

          // Bottom navigation bar
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: _currentIndex > 0
                        ? () => setState(() => _currentIndex--)
                        : null,
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: const Text('Previous'),
                  ),
                  const Spacer(),
                  if (isLast)
                    ElevatedButton.icon(
                      onPressed: () {
                        context.read<ProgressProvider>().recordQuizScore(
                              widget.title,
                              _score,
                              _questions.length,
                            );
                        setState(() => _submitted = true);
                      },
                      icon: const Icon(Icons.done_all_rounded),
                      label: const Text('Submit Quiz'),
                    )
                  else
                    FilledButton.icon(
                      onPressed: () => setState(() => _currentIndex++),
                      icon: const Icon(Icons.arrow_forward_rounded),
                      label: const Text('Next'),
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

class _ResultStat extends StatelessWidget {
  const _ResultStat({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            color: color,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
