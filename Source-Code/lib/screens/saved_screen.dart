import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saved')),
      body: const EmptyStateView(
        icon: Icons.bookmark_border_rounded,
        title: 'No saved items yet',
        message:
            'Bookmark historic markets, trading stories, and quizzes to revisit them anytime.',
      ),
    );
  }
}
