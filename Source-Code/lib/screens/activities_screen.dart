import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/heritage_content.dart';
import '../providers/saved_provider.dart';
import '../theme/app_theme.dart';
import 'interactive_activities_screen.dart';

class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key});

  void _openInteractive(BuildContext context, InteractiveActivityType type) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => InteractiveActivityScreen(type: type),
      ),
    );
  }

  void _openTopic(BuildContext context, HeritageTopic topic) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;
    final savedProvider = context.watch<SavedProvider>();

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
    final savedProvider = context.watch<SavedProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Activities & Learning')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Interactive Activities', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          _InteractiveCard(
            title: 'Identify Traditional Products',
            subtitle: 'Read clues and guess historic spices & textiles',
            icon: Icons.quiz_rounded,
            accentGold: accentGold,
            onTap: () => _openInteractive(
              context,
              InteractiveActivityType.identifyProducts,
            ),
          ),
          const SizedBox(height: 10),
          _InteractiveCard(
            title: 'Match Market Items',
            subtitle: 'Pair goods and tools with their historic markets',
            icon: Icons.link_rounded,
            accentGold: accentGold,
            onTap: () => _openInteractive(
              context,
              InteractiveActivityType.matchItems,
            ),
          ),
          const SizedBox(height: 10),
          _InteractiveCard(
            title: 'Discover Trading Practices',
            subtitle: 'Tap cards to reveal barter, hundis & sea routes',
            icon: Icons.handshake_rounded,
            accentGold: accentGold,
            onTap: () => _openInteractive(
              context,
              InteractiveActivityType.tradingPractices,
            ),
          ),
          const SizedBox(height: 22),
          Text('Heritage Readings', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          ...HeritageContent.topics.map(
            (topic) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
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
                  trailing: IconButton(
                    tooltip: savedProvider.isSaved('material:${topic.title}')
                        ? 'Remove learning material'
                        : 'Save learning material',
                    icon: Icon(
                      savedProvider.isSaved('material:${topic.title}')
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: accentGold,
                    ),
                    onPressed: () => savedProvider.toggle(
                      SavedItem(
                        id: 'material:${topic.title}',
                        type: 'Learning Material',
                        title: topic.title,
                        subtitle: '${topic.category} • ${topic.duration}',
                      ),
                    ),
                  ),
                  onTap: () => _openTopic(context, topic),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InteractiveCard extends StatelessWidget {
  const _InteractiveCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentGold,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentGold;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: accentGold.withValues(alpha: 0.2),
          child: Icon(icon, color: accentGold),
        ),
        title: Text(title, style: theme.textTheme.titleMedium),
        subtitle: Text(subtitle),
        trailing: Icon(Icons.play_arrow_rounded, color: accentGold),
        onTap: onTap,
      ),
    );
  }
}
