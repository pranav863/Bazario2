import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/constants.dart';
import '../providers/auth_provider.dart';
import '../providers/progress_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/heritage_widgets.dart';
import 'quiz_screen.dart';

class _MarketHighlight {
  const _MarketHighlight({
    required this.name,
    required this.location,
    required this.era,
    required this.icon,
  });

  final String name;
  final String location;
  final String era;
  final IconData icon;
}

class _ActivityItem {
  const _ActivityItem({
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.icon,
    required this.completed,
  });

  final String title;
  final String subtitle;
  final String duration;
  final IconData icon;
  final bool completed;
}

class _QuizItem {
  const _QuizItem({
    required this.title,
    required this.questions,
    required this.points,
    required this.difficulty,
  });

  final String title;
  final int questions;
  final int points;
  final String difficulty;
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onExploreCategories});

  final VoidCallback onExploreCategories;

  static const List<_MarketHighlight> _highlights = [
    _MarketHighlight(
      name: 'Grand Spice Bazaar',
      location: 'Old Quarter',
      era: '16th Century',
      icon: Icons.temple_hindu_rounded,
    ),
    _MarketHighlight(
      name: 'Silk Weavers Souk',
      location: 'Eastern Gate',
      era: '14th Century',
      icon: Icons.texture_rounded,
    ),
    _MarketHighlight(
      name: 'Copper & Brass Alley',
      location: 'Heritage Square',
      era: '18th Century',
      icon: Icons.handyman_rounded,
    ),
  ];

  static const List<_ActivityItem> _activities = [
    _ActivityItem(
      title: 'Origins of Barter Trade',
      subtitle: 'Story module • Ancient exchange routes',
      duration: '5 min',
      icon: Icons.auto_stories_rounded,
      completed: true,
    ),
    _ActivityItem(
      title: 'Mapping the Spice Trail',
      subtitle: 'Interactive guide • Maritime & land links',
      duration: '8 min',
      icon: Icons.map_rounded,
      completed: false,
    ),
    _ActivityItem(
      title: 'Artisan Guilds & Crafts',
      subtitle: 'Reading • Textiles, pottery & metalwork',
      duration: '6 min',
      icon: Icons.workspace_premium_rounded,
      completed: false,
    ),
  ];

  static const List<_QuizItem> _quizzes = [
    _QuizItem(
      title: 'Historic Market Trivia',
      questions: 8,
      points: 120,
      difficulty: 'Beginner',
    ),
    _QuizItem(
      title: 'Traditional Trading Terms',
      questions: 10,
      points: 180,
      difficulty: 'Intermediate',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;
    final userName = context.watch<AuthProvider>().currentUser?.name ?? 'Explorer';
    final progress = context.watch<ProgressProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            tooltip: 'Explore',
            onPressed: onExploreCategories,
            icon: Icon(Icons.explore_rounded, color: accentGold),
          ),
        ],
      ),
      body: HeritageResponsiveContainer(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            // Welcome Banner with subtle ornamental arch illustration
            HeritageEntrance(
              child: Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [HeritageColors.green, HeritageColors.brown],
                  ),
                  border: Border.all(color: HeritageColors.gold, width: 1.2),
                  boxShadow: [
                    BoxShadow(
                      color: HeritageColors.brown.withValues(alpha: 0.18),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    const Positioned.fill(child: HeritageArchPattern()),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'HERITAGE DASHBOARD',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: HeritageColors.goldLight,
                              letterSpacing: 1.6,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Welcome back, $userName',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: HeritageColors.cream,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            AppConstants.appTagline,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: HeritageColors.goldLight,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 16),

          // User Progress Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.trending_up_rounded, color: accentGold),
                      const SizedBox(width: 8),
                      Text('Your Progress', style: theme.textTheme.titleMedium),
                      const Spacer(),
                      Chip(
                        label: Text('Level ${progress.level}'),
                        side: BorderSide(color: accentGold),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _ProgressBarRow(
                    label: 'Overall Learning',
                    value: progress.overallProgress,
                    trailing: '${(progress.overallProgress * 100).round()}%',
                    color: theme.colorScheme.primary,
                    trackColor: accentGold.withValues(alpha: 0.2),
                  ),
                  const SizedBox(height: 10),
                  _ProgressBarRow(
                    label: 'Activities Completed',
                    value: progress.activitiesProgress,
                    trailing:
                        '${progress.completedCount} / ${ProgressProvider.totalActivitiesTarget}',
                    color: accentGold,
                    trackColor: accentGold.withValues(alpha: 0.2),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _ProgressStat(
                        label: 'Activities',
                        value:
                            '${progress.completedCount} / ${ProgressProvider.totalActivitiesTarget}',
                      ),
                      _ProgressStat(
                        label: 'Quizzes',
                        value:
                            '${progress.quizzesCompleted} / ${ProgressProvider.totalQuizzesTarget}',
                      ),
                      _ProgressStat(
                        label: 'Total Points',
                        value: '${progress.totalPoints} XP',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Historic Market Highlights
          Row(
            children: [
              Text('Historic Market Highlights', style: theme.textTheme.titleLarge),
              const Spacer(),
              TextButton(
                onPressed: onExploreCategories,
                child: const Text('See All'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 152,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _highlights.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final market = _highlights[index];
                return SizedBox(
                  width: 210,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(market.icon, color: accentGold, size: 30),
                          const Spacer(),
                          Text(
                            market.name,
                            style: theme.textTheme.titleMedium,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${market.location} • ${market.era}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),

          // Learning Activities
          Text('Learning Activities', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          ..._activities.map(
            (activity) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor:
                        theme.colorScheme.primary.withValues(alpha: 0.14),
                    child: Icon(
                      activity.icon,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  title: Text(activity.title, style: theme.textTheme.titleMedium),
                  subtitle: Text('${activity.subtitle} • ${activity.duration}'),
                  trailing: Icon(
                    activity.completed
                        ? Icons.check_circle_rounded
                        : Icons.play_circle_outline_rounded,
                    color: activity.completed
                        ? theme.colorScheme.primary
                        : accentGold,
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Opening "${activity.title}"...')),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Quizzes Section
          Text('Quizzes & Challenges', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          ..._quizzes.map(
            (quiz) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.quiz_rounded, color: accentGold, size: 32),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(quiz.title, style: theme.textTheme.titleMedium),
                            const SizedBox(height: 4),
                            Text(
                              '${quiz.questions} questions • ${quiz.difficulty} • ${quiz.points} XP',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => QuizScreen(title: quiz.title),
                            ),
                          );
                        },
                        child: const Text('Start'),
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
    );
  }
}

class _ProgressBarRow extends StatelessWidget {
  const _ProgressBarRow({
    required this.label,
    required this.value,
    required this.trailing,
    required this.color,
    required this.trackColor,
  });

  final String label;
  final double value;
  final String trailing;
  final Color color;
  final Color trackColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label, style: theme.textTheme.bodySmall),
            const Spacer(),
            Text(
              trailing,
              style: theme.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 9,
            backgroundColor: trackColor,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}

class _ProgressStat extends StatelessWidget {
  const _ProgressStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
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
