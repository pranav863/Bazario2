import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _LearningActivity {
  const _LearningActivity({
    required this.title,
    required this.type,
    required this.duration,
    required this.xp,
    required this.icon,
  });

  final String title;
  final String type;
  final String duration;
  final int xp;
  final IconData icon;
}

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  static const List<_LearningActivity> _items = [
    _LearningActivity(
      title: 'Origins of Barter Trade',
      type: 'Story Module',
      duration: '5 min',
      xp: 60,
      icon: Icons.auto_stories_rounded,
    ),
    _LearningActivity(
      title: 'Mapping the Spice Trail',
      type: 'Interactive Guide',
      duration: '8 min',
      xp: 100,
      icon: Icons.map_rounded,
    ),
    _LearningActivity(
      title: 'Historic Market Trivia',
      type: 'Quiz',
      duration: '6 min',
      xp: 120,
      icon: Icons.quiz_rounded,
    ),
    _LearningActivity(
      title: 'Artisan Guilds & Crafts',
      type: 'Reading',
      duration: '7 min',
      xp: 80,
      icon: Icons.workspace_premium_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;

    return Scaffold(
      appBar: AppBar(title: const Text('Activities')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _items.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = _items[index];
          return Card(
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor:
                    theme.colorScheme.primary.withValues(alpha: 0.14),
                child: Icon(item.icon, color: theme.colorScheme.primary),
              ),
              title: Text(item.title, style: theme.textTheme.titleMedium),
              subtitle: Text('${item.type} • ${item.duration} • ${item.xp} XP'),
              trailing: Icon(Icons.arrow_forward_ios_rounded,
                  size: 16, color: accentGold),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Opening "${item.title}"...')),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
