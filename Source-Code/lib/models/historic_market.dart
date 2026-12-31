import 'package:material_ui/material_ui.dart';

class HistoricMarket {
  const HistoricMarket({
    required this.name,
    required this.location,
    required this.era,
    required this.category,
    required this.products,
    required this.description,
    required this.historicalBackground,
    required this.tradingMethods,
    required this.interestingFacts,
    required this.imageCaptions,
    required this.icon,
  });

  final String name;
  final String location;
  final String era;
  final String category;
  final List<String> products;
  final String description;
  final String historicalBackground;
  final List<String> tradingMethods;
  final List<String> interestingFacts;
  final List<String> imageCaptions;
  final IconData icon;

  bool matches(String query) {
    final q = query.toLowerCase();
    return name.toLowerCase().contains(q) ||
        location.toLowerCase().contains(q) ||
        era.toLowerCase().contains(q) ||
        category.toLowerCase().contains(q) ||
        description.toLowerCase().contains(q) ||
        historicalBackground.toLowerCase().contains(q) ||
        products.any((p) => p.toLowerCase().contains(q));
  }
}
