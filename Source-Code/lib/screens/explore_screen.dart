import 'package:material_ui/material_ui.dart';

import '../data/heritage_content.dart';
import '../models/historic_market.dart';
import '../theme/app_theme.dart';
import '../widgets/empty_state_view.dart';
import 'market_detail_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  static const List<String> _filters = ['All', 'Spices', 'Textiles', 'Metalwork'];

  static const List<HistoricMarket> _markets = [
    HistoricMarket(
      name: 'Grand Spice Bazaar',
      location: 'Old Quarter, Jaipur',
      era: '16th Century',
      category: 'Spices',
      products: ['Cardamom', 'Saffron', 'Black Pepper', 'Cinnamon'],
      description: 'Fragrant lanes of cardamom, saffron, cinnamon, and heirloom teas.',
      historicalBackground:
          'Founded as a royal supply lane for caravans arriving along western trade routes, '
          'the Grand Spice Bazaar grew into a bustling hub where merchants graded, weighed, '
          'and blended rare spices before dispatching them across neighboring kingdoms.',
      tradingMethods: [
        'Balance-beam weighing overseen by guild officials for fair measurement.',
        'Bulk barter between caravan traders bringing salt and dry fruits for spices.',
        'Credit-based hundi notes for long-distance wholesale spice orders.',
      ],
      interestingFacts: [
        'Stalls were traditionally arranged so the strongest aromas sat near open courtyards.',
        'Cardamom and saffron were stored in sealed brass tins to preserve freshness.',
        'Morning auctions set daily spice prices echoed throughout the old quarter.',
      ],
      imageCaptions: [
        'Spice Lane Courtyard',
        'Saffron & Cardamom Stalls',
        'Heritage Archway Entrance',
      ],
      icon: Icons.temple_hindu_rounded,
    ),
    HistoricMarket(
      name: 'Silk Weavers Souk',
      location: 'Eastern Gate, Varanasi',
      era: '14th Century',
      category: 'Textiles',
      products: ['Banarasi Silk', 'Muslin', 'Indigo Dye', 'Brocade'],
      description: 'Hand-loomed silks, brocades, and natural indigo dyes passed down generations.',
      historicalBackground:
          'Nestled near historic river ghats, this market flourished around master weaving '
          'families whose intricate brocade motifs were prized by royal courts and travelers '
          'from distant lands.',
      tradingMethods: [
        'Direct loom-to-buyer commissions for ceremonial fabrics and brocades.',
        'Seasonal trade fairs synchronized with river transport and festivals.',
        'Guild-stamped authenticity marks verifying silk weight and zari purity.',
      ],
      interestingFacts: [
        'Some intricate brocade saris took several weeks of continuous hand-weaving.',
        'Natural indigo vats were kept in shaded alleys to protect the dye color.',
        'Merchants used silk sample books to take orders from distant cities.',
      ],
      imageCaptions: [
        'Handloom Weavers Alley',
        'Natural Dye Vats',
        'Silk Brocade Showcase',
      ],
      icon: Icons.texture_rounded,
    ),
    HistoricMarket(
      name: 'Copper & Brass Alley',
      location: 'Heritage Square, Hyderabad',
      era: '18th Century',
      category: 'Metalwork',
      products: ['Brass Lamps', 'Copper Urns', 'Bangles', 'Kitchenware'],
      description: 'Artisans hammering lamps, urns, and ornate kitchenware by hand.',
      historicalBackground:
          'Originally clustered beside city foundries, Copper & Brass Alley became known for '
          'its rhythmic hammering and finely engraved vessels used in homes, temples, and '
          'festive processions.',
      tradingMethods: [
        'Exchange of scrap metal toward newly crafted household vessels.',
        'Piece-weight pricing based on alloy quality and engraving detail.',
        'Apprentice-led guild shops guaranteeing lifelong repair and polishing.',
      ],
      interestingFacts: [
        'Sound tests were used by buyers to check the thickness of a brass vessel.',
        'Oil lamps from this alley were traded widely during autumn festivals.',
        'Many workshops still use hand tools modeled after 18th-century designs.',
      ],
      imageCaptions: [
        'Engraved Brass Lamps',
        'Artisan Forging Workshop',
        'Copper Vessel Display',
      ],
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
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => MarketDetailScreen(market: market),
                          ),
                        );
                      },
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
                                  Text(market.name,
                                      style: theme.textTheme.titleMedium),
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
                            Icon(Icons.arrow_forward_ios_rounded,
                                size: 16, color: accentGold),
                          ],
                        ),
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
