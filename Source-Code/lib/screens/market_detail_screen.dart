import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/historic_market.dart';
import '../providers/saved_provider.dart';
import '../theme/app_theme.dart';

class MarketDetailScreen extends StatelessWidget {
  const MarketDetailScreen({super.key, required this.market});

  final HistoricMarket market;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;
    final savedProvider = context.watch<SavedProvider>();
    final marketId = 'market:${market.name}';
    final isMarketSaved = savedProvider.isSaved(marketId);

    return Scaffold(
      appBar: AppBar(
        title: Text(market.name),
        actions: [
          IconButton(
            tooltip: isMarketSaved ? 'Remove favorite market' : 'Save market',
            icon: Icon(
              isMarketSaved
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              color: accentGold,
            ),
            onPressed: () {
              savedProvider.toggle(
                SavedItem(
                  id: marketId,
                  type: 'Market',
                  title: market.name,
                  subtitle: '${market.location} • ${market.era}',
                ),
              );
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isMarketSaved
                        ? 'Removed "${market.name}" from Saved'
                        : 'Saved "${market.name}"',
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          // Hero visual banner
          Container(
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  HeritageColors.green,
                  Color(0xFF173A2B),
                  HeritageColors.brown,
                ],
              ),
              border: Border.all(color: HeritageColors.gold, width: 1.4),
            ),
            child: Stack(
              children: [
                Positioned(
                  right: -12,
                  bottom: -12,
                  child: Icon(
                    market.icon,
                    size: 132,
                    color: HeritageColors.goldLight.withValues(alpha: 0.16),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Chip(
                        label: Text(market.era),
                        backgroundColor:
                            HeritageColors.gold.withValues(alpha: 0.28),
                        side: const BorderSide(color: HeritageColors.goldLight),
                        labelStyle: theme.textTheme.labelMedium?.copyWith(
                          color: HeritageColors.cream,
                          fontWeight: FontWeight.w700,
                        ),
                        visualDensity: VisualDensity.compact,
                      ),
                      const Spacer(),
                      Text(
                        market.name,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          color: HeritageColors.cream,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_rounded,
                            size: 18,
                            color: HeritageColors.goldLight,
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              market.location,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: HeritageColors.goldLight,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Historical Background
          _SectionCard(
            title: 'Historical Background',
            icon: Icons.history_edu_rounded,
            accentGold: accentGold,
            child: Text(
              market.historicalBackground,
              style: theme.textTheme.bodyLarge?.copyWith(height: 1.55),
            ),
          ),
          const SizedBox(height: 14),

          // Traditional Products
          _SectionCard(
            title: 'Traditional Products',
            icon: Icons.inventory_2_rounded,
            accentGold: accentGold,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: market.products
                  .map(
                    (product) => Chip(
                      avatar: Icon(
                        Icons.auto_awesome_rounded,
                        size: 16,
                        color: accentGold,
                      ),
                      label: Text(product),
                      side: BorderSide(color: accentGold.withValues(alpha: 0.6)),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),

          // Trading Methods
          _SectionCard(
            title: 'Trading Methods',
            icon: Icons.handshake_rounded,
            accentGold: accentGold,
            child: Column(
              children: market.tradingMethods
                  .map(
                    (method) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.check_circle_outline_rounded,
                              size: 18, color: theme.colorScheme.primary),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              method,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                height: 1.45,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),

          // Visual Gallery
          Text('Market Gallery', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          SizedBox(
            height: 132,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: market.imageCaptions.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                return SizedBox(
                  width: 190,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.photo_library_outlined,
                            size: 36,
                            color: accentGold,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            market.imageCaptions[index],
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),

          // Interesting Facts
          _SectionCard(
            title: 'Interesting Facts',
            icon: Icons.lightbulb_outline_rounded,
            accentGold: accentGold,
            child: Column(
              children: market.interestingFacts.map((fact) {
                final factId = 'fact:${market.name}:$fact';
                final isFactSaved = savedProvider.isSaved(factId);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.star_rounded, size: 18, color: accentGold),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          fact,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            height: 1.45,
                          ),
                        ),
                      ),
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        tooltip: isFactSaved ? 'Remove fact' : 'Save fact',
                        icon: Icon(
                          isFactSaved
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          size: 20,
                          color: accentGold,
                        ),
                        onPressed: () => savedProvider.toggle(
                          SavedItem(
                            id: factId,
                            type: 'Historic Fact',
                            title: fact,
                            subtitle: market.name,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.accentGold,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Color accentGold;
  final Widget child;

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
                Icon(icon, color: accentGold, size: 22),
                const SizedBox(width: 8),
                Text(title, style: theme.textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}
