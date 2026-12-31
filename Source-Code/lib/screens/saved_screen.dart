import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/saved_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state_view.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  static const List<String> _filters = [
    'All',
    'Market',
    'Historic Fact',
    'Learning Material',
  ];

  String _selectedFilter = 'All';

  IconData _iconForType(String type) => switch (type) {
        'Market' => Icons.storefront_rounded,
        'Historic Fact' => Icons.lightbulb_outline_rounded,
        _ => Icons.menu_book_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;
    final savedProvider = context.watch<SavedProvider>();

    final filtered = _selectedFilter == 'All'
        ? savedProvider.items
        : savedProvider.items
            .where((item) => item.type == _selectedFilter)
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: savedProvider.items.isEmpty
          ? const EmptyStateView(
              icon: Icons.bookmark_border_rounded,
              title: 'No saved items yet',
              message:
                  'Bookmark favorite markets, historic facts, and learning materials to revisit them anytime.',
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _filters.map((filter) {
                      final selected = filter == _selectedFilter;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(filter),
                          selected: selected,
                          selectedColor: accentGold.withValues(alpha: 0.35),
                          onSelected: (_) =>
                              setState(() => _selectedFilter = filter),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 14),
                ...filtered.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              theme.colorScheme.primary.withValues(alpha: 0.14),
                          child: Icon(
                            _iconForType(item.type),
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        title: Text(item.title, style: theme.textTheme.titleMedium),
                        subtitle: Text('${item.type} • ${item.subtitle}'),
                        trailing: IconButton(
                          tooltip: 'Remove from saved',
                          icon: Icon(Icons.bookmark_remove_rounded,
                              color: theme.colorScheme.error),
                          onPressed: () {
                            savedProvider.remove(item.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Removed "${item.title}"'),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
