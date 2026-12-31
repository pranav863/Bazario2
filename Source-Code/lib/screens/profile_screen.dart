import 'package:material_ui/material_ui.dart';

import '../widgets/empty_state_view.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const EmptyStateView(
        icon: Icons.person_outline,
        title: 'Guest Shopper',
        message: 'Account preferences, saved addresses, and order history will live here.',
      ),
    );
  }
}
