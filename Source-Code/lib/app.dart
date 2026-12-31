import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/constants.dart';
import 'providers/cart_provider.dart';
import 'screens/cart_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

class BazarioApp extends StatefulWidget {
  const BazarioApp({super.key});

  @override
  State<BazarioApp> createState() => _BazarioAppState();
}

class _BazarioAppState extends State<BazarioApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  bool _showSplash = true;
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(onExploreCategories: () => setState(() => _selectedIndex = 1)),
      const CategoriesScreen(),
      const CartScreen(),
      const ProfileScreen(),
    ];

    final mainShell = Scaffold(
      body: IndexedStack(index: _selectedIndex, children: destinations),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.category_outlined),
            selectedIcon: Icon(Icons.category),
            label: 'Categories',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Cart',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );

    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: _themeMode,
        home: AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          child: _showSplash
              ? SplashScreen(
                  key: const ValueKey('splash'),
                  onFinished: () => setState(() => _showSplash = false),
                )
              : KeyedSubtree(
                  key: const ValueKey('main'),
                  child: mainShell,
                ),
        ),
      ),
    );
  }
}
