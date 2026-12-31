import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: const EmptyStateView(
        icon: Icons.category_outlined,
        title: 'No categories loaded yet',
        message: 'Product categories will appear here once catalog data is added.',
      ),
    );
  }
}
