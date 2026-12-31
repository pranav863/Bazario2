import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class _OnboardingPageData {
  const _OnboardingPageData({
    required this.eyebrow,
    required this.title,
    required this.description,
    required this.icon,
    required this.highlights,
  });

  final String eyebrow;
  final String title;
  final String description;
  final IconData icon;
  final List<String> highlights;
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onFinished});

  final VoidCallback onFinished;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const List<_OnboardingPageData> _pages = [
    _OnboardingPageData(
      eyebrow: 'CHAPTER I',
      title: 'Historic Markets',
      description:
          'Step into centuries-old bazaars, spice alleys, and bustling town squares. Discover the architecture, culture, and timeless stories preserved in every corner.',
      icon: Icons.account_balance_rounded,
      highlights: ['Iconic Bazaars', 'Cultural Landmarks', 'Living Heritage'],
    ),
    _OnboardingPageData(
      eyebrow: 'CHAPTER II',
      title: 'Traditional Trading',
      description:
          'Experience the art of barter, regional crafts, and ancient trade routes. Learn how merchants connected distant communities through trust and skill.',
      icon: Icons.handshake_rounded,
      highlights: ['Barter & Exchange', 'Artisan Crafts', 'Trade Routes'],
    ),
    _OnboardingPageData(
      eyebrow: 'CHAPTER III',
      title: 'Learning Activities',
      description:
          'Turn curiosity into discovery with interactive market stories, heritage quizzes, and hands-on challenges designed for curious explorers.',
      icon: Icons.menu_book_rounded,
      highlights: ['Guided Stories', 'Fun Quizzes', 'Daily Challenges'],
    ),
  ];

  final PageController _pageController = PageController();
  int _currentPage = 0;

  bool get _isLastPage => _currentPage == _pages.length - 1;

  void _onNext() {
    if (_isLastPage) {
      widget.onFinished();
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final accentGold = isDark ? HeritageColors.darkGold : HeritageColors.gold;
    final indicatorInactive = isDark
        ? HeritageColors.darkBorder
        : HeritageColors.creamBorder;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top bar with Skip button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (!_isLastPage)
                    TextButton(
                      onPressed: widget.onFinished,
                      child: const Text('Skip'),
                    )
                  else
                    const SizedBox(height: 48),
                ],
              ),
            ),

            // Onboarding pages
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final page = _pages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 148,
                          height: 148,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: accentGold, width: 2),
                            color: isDark
                                ? HeritageColors.darkSurface
                                : HeritageColors.creamSurface,
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: theme.colorScheme.primary.withValues(alpha: 0.12),
                              border: Border.all(
                                color: accentGold.withValues(alpha: 0.55),
                                width: 1.2,
                              ),
                            ),
                            child: Icon(
                              page.icon,
                              size: 64,
                              color: theme.colorScheme.primary,
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Text(
                          page.eyebrow,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: accentGold,
                            letterSpacing: 2.0,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          page.title,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          page.description,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            height: 1.55,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          alignment: WrapAlignment.center,
                          children: page.highlights
                              .map(
                                (label) => Chip(
                                  label: Text(label),
                                  side: BorderSide(color: accentGold.withValues(alpha: 0.7)),
                                  backgroundColor: isDark
                                      ? HeritageColors.darkSurface
                                      : HeritageColors.creamSurface,
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Indicator + Action button
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(_pages.length, (index) {
                      final isActive = index == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: isActive ? 28 : 8,
                        decoration: BoxDecoration(
                          color: isActive ? accentGold : indicatorInactive,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: _isLastPage
                        ? ElevatedButton.icon(
                            onPressed: _onNext,
                            icon: const Icon(Icons.explore_rounded),
                            label: const Text('Get Started'),
                          )
                        : FilledButton.icon(
                            onPressed: _onNext,
                            icon: const Icon(Icons.arrow_forward_rounded),
                            label: const Text('Next'),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
