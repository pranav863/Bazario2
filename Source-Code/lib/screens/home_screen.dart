import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onExploreCategories});

  final VoidCallback onExploreCategories;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            tooltip: 'Featured',
            onPressed: onExploreCategories,
            icon: Icon(Icons.auto_awesome_rounded, color: accentGold),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.storefront_rounded, color: accentGold, size: 28),
                      const SizedBox(width: 10),
                      Text(
                        'ARTISAN MARKETPLACE',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: accentGold,
                          letterSpacing: 1.4,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Welcome to ${AppConstants.appName}',
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Curated heritage goods, timeless essentials, and effortless shopping crafted with warmth.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                      height: 1.5,
                    ),
                  ),
                  const Divider(),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      FilledButton.icon(
                        onPressed: onExploreCategories,
                        icon: const Icon(Icons.explore_rounded),
                        label: const Text('Explore Categories'),
                      ),
                      ElevatedButton.icon(
                        onPressed: onExploreCategories,
                        icon: const Icon(Icons.workspace_premium_rounded),
                        label: const Text('Signature Picks'),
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
