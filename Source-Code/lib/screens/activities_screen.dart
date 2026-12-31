import 'package:material_ui/material_ui.dart';

import '../data/heritage_content.dart';
import '../theme/app_theme.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  void _openTopic(BuildContext context, HeritageTopic topic) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.72,
          minChildSize: 0.5,
          maxChildSize: 0.92,
          builder: (_, scrollController) {
            return ListView(
              controller: scrollController,
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
              children: [
                Text(
                  topic.category.toUpperCase(),
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: accentGold,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(topic.title, style: theme.textTheme.headlineSmall),
                const SizedBox(height: 12),
                Text(
                  topic.details,
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
                ),
                const Divider(),
                Text('Key Highlights', style: theme.textTheme.titleMedium),
                const SizedBox(height: 10),
                ...topic.keyFacts.map(
                  (fact) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.auto_awesome_rounded,
                            size: 18, color: accentGold),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            fact,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              height: 1.45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  icon: const Icon(Icons.check_rounded),
                  label: const Text('Done Reading'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;

    return Scaffold(
      appBar: AppBar(title: const Text('Activities & Learning')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: HeritageContent.topics.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final topic = HeritageContent.topics[index];
          return Card(
            child: ListTile(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              leading: CircleAvatar(
                radius: 24,
                backgroundColor:
                    theme.colorScheme.primary.withValues(alpha: 0.14),
                child: Icon(topic.icon, color: theme.colorScheme.primary),
              ),
              title: Text(topic.title, style: theme.textTheme.titleMedium),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '${topic.category} • ${topic.duration}\n${topic.summary}',
                ),
              ),
              isThreeLine: true,
              trailing: Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: accentGold,
              ),
              onTap: () => _openTopic(context, topic),
            ),
          );
        },
      ),
    );
  }
}
