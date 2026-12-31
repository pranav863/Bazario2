import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;

    return Scaffold(
      appBar: AppBar(title: const Text('About Bazario')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Brand header
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [HeritageColors.green, HeritageColors.brown],
              ),
              border: Border.all(color: HeritageColors.gold, width: 1.2),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.storefront_rounded,
                  size: 48,
                  color: HeritageColors.goldLight,
                ),
                const SizedBox(height: 10),
                Text(
                  AppConstants.appName,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    color: HeritageColors.cream,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  AppConstants.appTagline,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: HeritageColors.goldLight,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 10),
                Chip(
                  label: const Text('Version 1.0.0'),
                  backgroundColor: HeritageColors.gold.withValues(alpha: 0.25),
                  side: const BorderSide(color: HeritageColors.goldLight),
                  labelStyle: theme.textTheme.labelSmall?.copyWith(
                    color: HeritageColors.cream,
                    fontWeight: FontWeight.w700,
                  ),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          _AboutCard(
            icon: Icons.account_balance_rounded,
            title: 'Culture & Heritage Domain',
            accentGold: accentGold,
            body:
                'Bazario belongs to the Culture & Heritage domain, celebrating '
                'timeless traditions, regional craftsmanship, and living history. '
                'By presenting heritage knowledge in a warm, accessible mobile '
                'experience, it helps learners connect with the stories that '
                'shaped communities over centuries.',
          ),
          const SizedBox(height: 12),

          _AboutCard(
            icon: Icons.handshake_rounded,
            title: 'Historic Market Life',
            accentGold: accentGold,
            body:
                'Long before modern malls and digital commerce, bazaars, haats, '
                'and souks served as the heartbeat of cities and villages. They '
                'were spaces where spices, silks, brassware, ideas, and languages '
                'mingled through barter, merchant guilds (shrenis), hundis, and '
                'seasonal trade routes.',
          ),
          const SizedBox(height: 12),

          _AboutCard(
            icon: Icons.auto_stories_rounded,
            title: 'Purpose of Bazario',
            accentGold: accentGold,
            body:
                'Bazario is designed to make exploring historic markets engaging, '
                'interactive, and memorable. Through curated market profiles, '
                'educational readings, hands-on activities, quizzes, bookmarks, '
                'and progress tracking, it turns cultural discovery into an '
                'enjoyable everyday habit—working seamlessly offline with local storage.',
          ),
        ],
      ),
    );
  }
}

class _AboutCard extends StatelessWidget {
  const _AboutCard({
    required this.icon,
    required this.title,
    required this.accentGold,
    required this.body,
  });

  final IconData icon;
  final String title;
  final Color accentGold;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: accentGold, size: 24),
                const SizedBox(width: 10),
                Text(title, style: theme.textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              body,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.55,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
