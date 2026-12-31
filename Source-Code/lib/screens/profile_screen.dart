import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../data/achievements.dart';
import '../providers/auth_provider.dart';
import '../providers/progress_provider.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.onLogout});

  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;
    final user = context.watch<AuthProvider>().currentUser;
    final progress = context.watch<ProgressProvider>();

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
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: onLogout,
                      icon: const Icon(Icons.logout_rounded),
                      label: const Text('Logout'),
                    ),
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
        ],
      ),
    );
  }
}
