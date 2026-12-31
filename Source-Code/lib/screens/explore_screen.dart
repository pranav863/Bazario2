import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _HistoricMarket {
  const _HistoricMarket({
    required this.name,
    required this.location,
    required this.era,
    required this.category,
    required this.description,
    required this.icon,
  });

  final String name;
  final String location;
  final String era;
  final String category;
  final String description;
  final IconData icon;
}

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const List<String> _filters = ['All', 'Spices', 'Textiles', 'Metalwork'];

  static const List<_HistoricMarket> _markets = [
    _HistoricMarket(
      name: 'Grand Spice Bazaar',
      location: 'Old Quarter',
      era: '16th Century',
      category: 'Spices',
      description: 'Fragrant lanes of cardamom, saffron, cinnamon, and heirloom teas.',
      icon: Icons.temple_hindu_rounded,
    ),
    _HistoricMarket(
      name: 'Silk Weavers Souk',
      location: 'Eastern Gate',
      era: '14th Century',
      category: 'Textiles',
      description: 'Hand-loomed silks, brocades, and natural indigo dyes passed down generations.',
      icon: Icons.texture_rounded,
    ),
    _HistoricMarket(
      name: 'Copper & Brass Alley',
      location: 'Heritage Square',
      era: '18th Century',
      category: 'Metalwork',
      description: 'Artisans hammering lamps, urns, and ornate kitchenware by hand.',
      icon: Icons.handyman_rounded,
    ),
  ];

  String _selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;

    final filtered = _selectedFilter == 'All'
        ? _markets
        : _markets.where((m) => m.category == _selectedFilter).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Explore Markets')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _filters.map((filter) {
              final selected = filter == _selectedFilter;
              return ChoiceChip(
                label: Text(filter),
                selected: selected,
                selectedColor: accentGold.withValues(alpha: 0.35),
                side: BorderSide(
                  color: selected ? accentGold : theme.colorScheme.outline,
                ),
                onSelected: (_) => setState(() => _selectedFilter = filter),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          ...filtered.map(
            (market) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor:
                            theme.colorScheme.primary.withValues(alpha: 0.14),
                        child: Icon(
                          market.icon,
                          color: theme.colorScheme.primary,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(market.name, style: theme.textTheme.titleMedium),
                            const SizedBox(height: 2),
                            Text(
                              '${market.location} • ${market.era}',
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: accentGold,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              market.description,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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
