import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onExploreCategories});

  final VoidCallback onExploreCategories;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appName)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome to ${AppConstants.appName}',
                    style: theme.textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Discover local essentials, browse categories, and manage your cart seamlessly.',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: onExploreCategories,
                    icon: const Icon(Icons.explore),
                    label: const Text('Explore Categories'),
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
