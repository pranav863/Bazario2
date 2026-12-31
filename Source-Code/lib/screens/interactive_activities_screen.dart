import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum InteractiveActivityType { identifyProducts, matchItems, tradingPractices }

class InteractiveActivityScreen extends StatelessWidget {
  const InteractiveActivityScreen({super.key, required this.type});

  final InteractiveActivityType type;

  @override
  Widget build(BuildContext context) {
    final (title, body) = switch (type) {
      InteractiveActivityType.identifyProducts => (
          'Identify Traditional Products',
          const _IdentifyProductsView(),
        ),
      InteractiveActivityType.matchItems => (
          'Match Market Items',
          const _MatchItemsView(),
        ),
      InteractiveActivityType.tradingPractices => (
          'Trading Practices Discovery',
          const _TradingPracticesView(),
        ),
    };

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: body,
    );
  }
}

// 1. Identify Traditional Products
class _ProductQuestion {
  const _ProductQuestion({
    required this.clue,
    required this.options,
    required this.correctIndex,
    required this.fact,
    required this.icon,
  });

  final String clue;
  final List<String> options;
  final int correctIndex;
  final String fact;
  final IconData icon;
}

class _IdentifyProductsView extends StatefulWidget {
  const _IdentifyProductsView();

  @override
  State<_IdentifyProductsView> createState() => _IdentifyProductsViewState();
}

class _IdentifyProductsViewState extends State<_IdentifyProductsView> {
  static const List<_ProductQuestion> _questions = [
    _ProductQuestion(
      clue:
          'Known historically as "black gold", this spice drove ancient maritime trade from India’s Malabar Coast.',
      options: ['Cardamom', 'Black Pepper', 'Saffron', 'Cloves'],
      correctIndex: 1,
      fact: 'Black pepper was so prized it was sometimes used as currency in ancient trade.',
      icon: Icons.grain_rounded,
    ),
    _ProductQuestion(
      clue:
          'This ultra-fine handwoven cotton fabric was celebrated worldwide for its lightness and craftsmanship.',
      options: ['Muslin', 'Jute', 'Wool Felt', 'Denim'],
      correctIndex: 0,
      fact: 'Fine muslin was exported across Asia and Europe through historic port markets.',
      icon: Icons.texture_rounded,
    ),
    _ProductQuestion(
      clue:
          'Harvested from delicate flower stigmas, this golden spice is stored in sealed brass tins in historic bazaars.',
      options: ['Turmeric', 'Cinnamon', 'Saffron', 'Nutmeg'],
      correctIndex: 2,
      fact: 'Saffron has been treasured for centuries for its aroma, color, and culinary use.',
      icon: Icons.local_florist_rounded,
    ),
  ];

  int _index = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;

  void _selectOption(int optionIndex) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = optionIndex;
      if (optionIndex == _questions[_index].correctIndex) {
        _score++;
      }
    });
  }

  void _next() {
    if (_index < _questions.length - 1) {
      setState(() {
        _index++;
        _selectedOption = null;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;

    if (_finished) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.workspace_premium_rounded,
                      size: 56, color: accentGold),
                  const SizedBox(height: 14),
                  Text('Activity Complete!', style: theme.textTheme.headlineSmall),
                  const SizedBox(height: 8),
                  Text(
                    'You identified $_score out of ${_questions.length} traditional products.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: _restart,
                    icon: const Icon(Icons.replay_rounded),
                    label: const Text('Play Again'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final question = _questions[_index];
    final answered = _selectedOption != null;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Product ${_index + 1} of ${_questions.length}  •  Score: $_score',
          style: theme.textTheme.labelLarge?.copyWith(color: accentGold),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(question.icon, size: 48, color: theme.colorScheme.primary),
                const SizedBox(height: 12),
                Text(
                  question.clue,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium?.copyWith(height: 1.45),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ...List.generate(question.options.length, (i) {
          final isSelected = _selectedOption == i;
          final isCorrect = i == question.correctIndex;
          Color? borderColor;
          if (answered) {
            if (isCorrect) {
              borderColor = theme.colorScheme.primary;
            } else if (isSelected) {
              borderColor = theme.colorScheme.error;
            }
          }
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: OutlinedButton(
              onPressed: answered ? null : () => _selectOption(i),
              style: OutlinedButton.styleFrom(
                side: borderColor != null
                    ? BorderSide(color: borderColor, width: 2)
                    : null,
                alignment: Alignment.centerLeft,
              ),
              child: Text(question.options[i]),
            ),
          );
        }),
        if (answered) ...[
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    _selectedOption == question.correctIndex
                        ? Icons.check_circle_rounded
                        : Icons.info_outline_rounded,
                    color: _selectedOption == question.correctIndex
                        ? theme.colorScheme.primary
                        : accentGold,
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(question.fact)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _next,
            icon: const Icon(Icons.arrow_forward_rounded),
            label: Text(
              _index == _questions.length - 1 ? 'See Score' : 'Next Product',
            ),
          ),
        ],
      ],
    );
  }
}

// 2. Match Market Items
class _MatchItemsView extends StatefulWidget {
  const _MatchItemsView();

  @override
  State<_MatchItemsView> createState() => _MatchItemsViewState();
}

class _MatchItemsViewState extends State<_MatchItemsView> {
  static const Map<String, String> _pairs = {
    'Saffron & Cardamom': 'Grand Spice Bazaar',
    'Banarasi Silk': 'Silk Weavers Souk',
    'Engraved Brass Lamps': 'Copper & Brass Alley',
    'Hundi Credit Note': 'Merchant Guilds',
  };

  final Set<String> _matchedItems = {};
  String? _selectedItem;
  String? _feedback;

  void _tapTarget(String target) {
    final item = _selectedItem;
    if (item == null) {
      setState(() => _feedback = 'Select a market item first.');
      return;
    }
    if (_pairs[item] == target) {
      setState(() {
        _matchedItems.add(item);
        _selectedItem = null;
        _feedback = 'Matched "$item" with $target!';
      });
    } else {
      setState(() {
        _selectedItem = null;
        _feedback = 'Not quite—try another match for "$item".';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;
    final allMatched = _matchedItems.length == _pairs.length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Tap an item, then tap its matching historic market or guild.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        Text('Market Items', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _pairs.keys.map((item) {
            final matched = _matchedItems.contains(item);
            final selected = _selectedItem == item;
            return ChoiceChip(
              label: Text(item),
              selected: selected,
              avatar: matched
                  ? Icon(Icons.check_circle_rounded,
                      size: 18, color: theme.colorScheme.primary)
                  : null,
              selectedColor: accentGold.withValues(alpha: 0.35),
              onSelected: matched
                  ? null
                  : (_) => setState(() {
                        _selectedItem = item;
                        _feedback = null;
                      }),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
        Text('Historic Markets & Guilds', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        ..._pairs.values.map((target) {
          final isMatched = _pairs.entries
              .any((e) => e.value == target && _matchedItems.contains(e.key));
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: ListTile(
                title: Text(target, style: theme.textTheme.titleMedium),
                trailing: Icon(
                  isMatched
                      ? Icons.check_circle_rounded
                      : Icons.link_rounded,
                  color: isMatched ? theme.colorScheme.primary : accentGold,
                ),
                onTap: isMatched ? null : () => _tapTarget(target),
              ),
            ),
          );
        }),
        if (_feedback != null) ...[
          const SizedBox(height: 8),
          Text(
            _feedback!,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
        if (allMatched) ...[
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => setState(() {
              _matchedItems.clear();
              _selectedItem = null;
              _feedback = null;
            }),
            icon: const Icon(Icons.replay_rounded),
            label: const Text('All Matched! Play Again'),
          ),
        ],
      ],
    );
  }
}

// 3. Discovering Historical Trading Practices
class _TradingPracticesView extends StatefulWidget {
  const _TradingPracticesView();

  @override
  State<_TradingPracticesView> createState() => _TradingPracticesViewState();
}

class _TradingPracticesViewState extends State<_TradingPracticesView> {
  static const List<(String, String, IconData)> _practices = [
    (
      'Barter Exchange',
      'Local communities traded grain, salt, spices, and cloth directly based on mutual need before coins became widespread.',
      Icons.swap_horiz_rounded,
    ),
    (
      'Hundi Notes',
      'Trusted written bills of exchange allowed traveling merchants to deposit funds in one city and withdraw them safely in another.',
      Icons.receipt_long_rounded,
    ),
    (
      'Guild Standards (Shrenis)',
      'Artisan guilds inspected product quality, regulated weights and measures, and trained apprentices for generations.',
      Icons.verified_rounded,
    ),
    (
      'Monsoon Maritime Trade',
      'Coastal sailors timed long sea voyages with seasonal southwest and northeast monsoon winds linking India with distant ports.',
      Icons.sailing_rounded,
    ),
  ];

  final Set<int> _revealed = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Discovered ${_revealed.length} of ${_practices.length} trading practices',
          style: theme.textTheme.labelLarge?.copyWith(color: accentGold),
        ),
        const SizedBox(height: 12),
        ...List.generate(_practices.length, (i) {
          final (title, description, icon) = _practices[i];
          final isOpen = _revealed.contains(i);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => setState(() => _revealed.add(i)),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(icon, color: accentGold, size: 28),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(title, style: theme.textTheme.titleMedium),
                          ),
                          Icon(
                            isOpen
                                ? Icons.check_circle_rounded
                                : Icons.touch_app_rounded,
                            color: isOpen
                                ? theme.colorScheme.primary
                                : accentGold,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        isOpen
                            ? description
                            : 'Tap to reveal how merchants used this historical trading practice.',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: isOpen
                              ? theme.colorScheme.onSurface
                              : theme.colorScheme.onSurfaceVariant,
                          fontStyle: isOpen ? FontStyle.normal : FontStyle.italic,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
