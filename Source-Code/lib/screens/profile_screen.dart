import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/achievements.dart';
import '../providers/auth_provider.dart';
import '../providers/progress_provider.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';
import 'about_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onLogout});

  final VoidCallback onLogout;

  void _openEditProfile(BuildContext context) {
    final auth = context.read<AuthProvider>();
    final user = auth.currentUser;
    final nameController = TextEditingController(text: user?.name ?? '');
    final phoneController = TextEditingController(text: user?.phone ?? '');

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Edit Profile'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone Number',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              final updated = await auth.updateProfile(
                name: nameController.text,
                phone: phoneController.text,
              );
              if (dialogContext.mounted) {
                Navigator.of(dialogContext).pop();
              }
              if (updated && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile updated.')),
                );
              }
            },
            child: const Text('Save'),
          ),
          const SizedBox(height: 20),
          Text('Settings & Support', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: Icon(
                    settings.isDarkMode
                        ? Icons.dark_mode_rounded
                        : Icons.light_mode_rounded,
                    color: accentGold,
                  ),
                  title: Text(
                    settings.isDarkMode ? 'Dark Mode' : 'Light Mode',
                  ),
                  subtitle: const Text('Switch between light and dark theme'),
                  value: settings.isDarkMode,
                  onChanged: settings.setDarkMode,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: Icon(
                    Icons.notifications_outlined,
                    color: accentGold,
                  ),
                  title: const Text('Notifications'),
                  subtitle:
                      const Text('Daily market stories & quiz reminders'),
                  value: settings.notificationsEnabled,
                  onChanged: settings.setNotificationsEnabled,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.privacy_tip_outlined, color: accentGold),
                  title: const Text('Privacy Information'),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () => _showInfoDialog(
                    context,
                    title: 'Privacy Information',
                    content:
                        'Bazario runs as a local offline demonstration app. '
                        'Your account details, saved items, and learning progress '
                        'are stored only on your device using SharedPreferences '
                        'and are never sent to external servers.',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.help_outline_rounded, color: accentGold),
                  title: const Text('Help & Support'),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () => _showInfoDialog(
                    context,
                    title: 'Help & Support',
                    content:
                        'Use Explore to search historic markets, Activities to '
                        'complete readings and games, Saved to manage bookmarks, '
                        'and Quizzes from Home to earn XP and unlock badges.',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.info_outline_rounded, color: accentGold),
                  title: const Text('About Bazario'),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const AboutScreen(),
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    Icons.logout_rounded,
                    color: theme.colorScheme.error,
                  ),
                  title: Text(
                    'Logout',
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                  onTap: onLogout,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showInfoDialog(
    BuildContext context, {
    required String title,
    required String content,
  }) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;
    final user = context.watch<AuthProvider>().currentUser;
    final progress = context.watch<ProgressProvider>();
    final settings = context.watch<SettingsProvider>();

    final unlockedCount = AchievementsCatalog.badges
        .where((b) => b.isUnlocked(progress))
        .length;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: accentGold, width: 2),
                      color: theme.colorScheme.primary.withValues(alpha: 0.12),
                    ),
                    child: Icon(
                      Icons.person_rounded,
                      size: 40,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    user?.name ?? 'Guest Shopper',
                    style: theme.textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  if (user != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      user.email,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user.phone,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                  const SizedBox(height: 12),
                  Chip(
                    avatar: Icon(Icons.stars_rounded,
                        size: 18, color: accentGold),
                    label: Text(
                      'Level ${progress.level} • ${progress.totalPoints} XP',
                    ),
                    side: BorderSide(color: accentGold),
                  ),
                  const Divider(),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => _openEditProfile(context),
                          icon: const Icon(Icons.edit_outlined),
                          label: const Text('Edit Profile'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: onLogout,
                          icon: const Icon(Icons.logout_rounded),
                          label: const Text('Logout'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Learning Statistics', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _ProfileStat(
                        label: 'Activities',
                        value: '${progress.completedCount}',
                      ),
                      _ProfileStat(
                        label: 'Quizzes',
                        value: '${progress.quizzesCompleted}',
                      ),
                      _ProfileStat(
                        label: 'Total XP',
                        value: '${progress.totalPoints}',
                      ),
                      _ProfileStat(
                        label: 'Badges',
                        value: '$unlockedCount',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Text('Achievements & Rewards', style: theme.textTheme.titleLarge),
              const Spacer(),
              Text(
                '$unlockedCount / ${AchievementsCatalog.badges.length}',
                style: theme.textTheme.labelLarge?.copyWith(color: accentGold),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...AchievementsCatalog.badges.map((badge) {
            final unlocked = badge.isUnlocked(progress);
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: unlocked
                        ? accentGold.withValues(alpha: 0.28)
                        : theme.colorScheme.surfaceContainerHighest,
                    child: Icon(
                      badge.icon,
                      color: unlocked
                          ? accentGold
                          : theme.colorScheme.onSurfaceVariant
                              .withValues(alpha: 0.5),
                    ),
                  ),
                  title: Text(badge.title, style: theme.textTheme.titleMedium),
                  subtitle: Text('${badge.description}\nReward: ${badge.reward}'),
                  isThreeLine: true,
                  trailing: Icon(
                    unlocked
                        ? Icons.verified_rounded
                        : Icons.lock_outline_rounded,
                    color: unlocked
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurfaceVariant
                            .withValues(alpha: 0.5),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: 20),
          Text('Settings & Support', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: Icon(
                    settings.isDarkMode
                        ? Icons.dark_mode_rounded
                        : Icons.light_mode_rounded,
                    color: accentGold,
                  ),
                  title: Text(
                    settings.isDarkMode ? 'Dark Mode' : 'Light Mode',
                  ),
                  subtitle: const Text('Switch between light and dark theme'),
                  value: settings.isDarkMode,
                  onChanged: settings.setDarkMode,
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: Icon(
                    Icons.notifications_outlined,
                    color: accentGold,
                  ),
                  title: const Text('Notifications'),
                  subtitle:
                      const Text('Daily market stories & quiz reminders'),
                  value: settings.notificationsEnabled,
                  onChanged: settings.setNotificationsEnabled,
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.privacy_tip_outlined, color: accentGold),
                  title: const Text('Privacy Information'),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () => _showInfoDialog(
                    context,
                    title: 'Privacy Information',
                    content:
                        'Bazario runs as a local offline demonstration app. '
                        'Your account details, saved items, and learning progress '
                        'are stored only on your device using SharedPreferences '
                        'and are never sent to external servers.',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.help_outline_rounded, color: accentGold),
                  title: const Text('Help & Support'),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () => _showInfoDialog(
                    context,
                    title: 'Help & Support',
                    content:
                        'Use Explore to search historic markets, Activities to '
                        'complete readings and games, Saved to manage bookmarks, '
                        'and Quizzes from Home to earn XP and unlock badges.',
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.info_outline_rounded, color: accentGold),
                  title: const Text('About Bazario'),
                  trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const AboutScreen(),
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(
                    Icons.logout_rounded,
                    color: theme.colorScheme.error,
                  ),
                  title: Text(
                    'Logout',
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                  onTap: onLogout,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 2),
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
