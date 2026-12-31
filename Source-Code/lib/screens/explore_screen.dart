import 'package:material_ui/material_ui.dart';

import '../data/heritage_content.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state_view.dart';

class _HistoricMarket {
  const _HistoricMarket({
    required this.name,
    required this.location,
    required this.era,
    required this.category,
    required this.products,
    required this.description,
    required this.icon,
  });

  final String name;
  final String location;
  final String era;
  final String category;
  final List<String> products;
  final String description;
  final IconData icon;

  bool matches(String query) {
    final q = query.toLowerCase();
    return name.toLowerCase().contains(q) ||
        location.toLowerCase().contains(q) ||
        era.toLowerCase().contains(q) ||
        category.toLowerCase().contains(q) ||
        description.toLowerCase().contains(q) ||
        products.any((p) => p.toLowerCase().contains(q));
  }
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
      location: 'Old Quarter, Jaipur',
      era: '16th Century',
      category: 'Spices',
      products: ['Cardamom', 'Saffron', 'Black Pepper', 'Cinnamon'],
      description: 'Fragrant lanes of cardamom, saffron, cinnamon, and heirloom teas.',
      icon: Icons.temple_hindu_rounded,
    ),
    _HistoricMarket(
      name: 'Silk Weavers Souk',
      location: 'Eastern Gate, Varanasi',
      era: '14th Century',
      category: 'Textiles',
      products: ['Banarasi Silk', 'Muslin', 'Indigo Dye', 'Brocade'],
      description: 'Hand-loomed silks, brocades, and natural indigo dyes passed down generations.',
      icon: Icons.texture_rounded,
    ),
    _HistoricMarket(
      name: 'Copper & Brass Alley',
      location: 'Heritage Square, Hyderabad',
      era: '18th Century',
      category: 'Metalwork',
      products: ['Brass Lamps', 'Copper Urns', 'Bangles', 'Kitchenware'],
      description: 'Artisans hammering lamps, urns, and ornate kitchenware by hand.',
      icon: Icons.handyman_rounded,
    ),
  ];

  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openTopic(BuildContext context, HeritageTopic topic) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                topic.category.toUpperCase(),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: accentGold,
                  letterSpacing: 1.4,
                ),
              ),
              const SizedBox(height: 8),
              Text(topic.title, style: theme.textTheme.headlineSmall),
              const SizedBox(height: 12),
              Text(
                topic.details,
                style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;
    final trimmedQuery = _query.trim().toLowerCase();

    final filteredMarkets = _markets.where((market) {
      final matchesFilter =
          _selectedFilter == 'All' || market.category == _selectedFilter;
      final matchesQuery =
          trimmedQuery.isEmpty || market.matches(trimmedQuery);
      return matchesFilter && matchesQuery;
    }).toList();

    final matchingTopics = trimmedQuery.isEmpty
        ? <HeritageTopic>[]
        : HeritageContent.topics.where((topic) {
            return topic.category.toLowerCase().contains(trimmedQuery) ||
                topic.title.toLowerCase().contains(trimmedQuery) ||
                topic.summary.toLowerCase().contains(trimmedQuery) ||
                topic.details.toLowerCase().contains(trimmedQuery) ||
                topic.keyFacts.any((f) => f.toLowerCase().contains(trimmedQuery));
          }).toList();

    final hasNoResults = filteredMarkets.isEmpty && matchingTopics.isEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Explore Markets')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Working search bar
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'Search markets, locations, products, or history...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                      icon: const Icon(Icons.close_rounded),
                    )
                  : null,
            ),
          ),
          const SizedBox(height: 12),

          // Category filter chips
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

          if (hasNoResults)
            EmptyStateView(
              icon: Icons.search_off_rounded,
              title: 'No matching results',
              message: 'Try searching for "spice", "Jaipur", "silk", or "barter".',
              action: TextButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _query = '';
                    _selectedFilter = 'All';
                  });
                },
                child: const Text('Reset Search'),
              ),
            )
          else ...[
            if (filteredMarkets.isNotEmpty) ...[
              Text('Historic Markets', style: theme.textTheme.titleLarge),
              const SizedBox(height: 10),
              ...filteredMarkets.map(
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
                                const SizedBox(height: 8),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 6,
                                  children: market.products
                                      .map(
                                        (p) => Chip(
                                          label: Text(p),
                                          visualDensity: VisualDensity.compact,
                                        ),
                                      )
                                      .toList(),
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
            if (matchingTopics.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text('Historic Information', style: theme.textTheme.titleLarge),
              const SizedBox(height: 10),
              ...matchingTopics.map(
                (topic) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: ListTile(
                      leading: Icon(topic.icon, color: accentGold),
                      title: Text(topic.title, style: theme.textTheme.titleMedium),
                      subtitle: Text(topic.summary),
                      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                      onTap: () => _openTopic(context, topic),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
