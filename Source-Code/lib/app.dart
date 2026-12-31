import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/constants.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/progress_provider.dart';
import 'providers/saved_provider.dart';
import 'providers/settings_provider.dart';
import 'screens/activities_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/saved_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

enum _AppStage { splash, onboarding, login, main }

class BazarioApp extends StatefulWidget {
  const BazarioApp({super.key});

  @override
  State<BazarioApp> createState() => _BazarioAppState();
}

class _BazarioAppState extends State<BazarioApp> {
  late final AuthProvider _authProvider;
  late final SettingsProvider _settingsProvider;
  _AppStage _stage = _AppStage.splash;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _authProvider = AuthProvider()..init();
    _settingsProvider = SettingsProvider()..load();
  }

  void _onSplashFinished() {
    if (_authProvider.isAuthenticated) {
      setState(() => _stage = _AppStage.main);
    } else if (_authProvider.onboardingDone) {
      setState(() => _stage = _AppStage.login);
    } else {
      setState(() => _stage = _AppStage.onboarding);
    }
  }

  Future<void> _onOnboardingFinished() async {
    await _authProvider.completeOnboarding();
    if (mounted) {
      setState(() => _stage = _AppStage.login);
    }
  }

  Future<void> _onLogout() async {
    await _authProvider.logout();
    if (mounted) {
      setState(() {
        _selectedIndex = 0;
        _stage = _AppStage.login;
      });
    }
  }

  @override
  void dispose() {
    _authProvider.dispose();
    _settingsProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      HomeScreen(onExploreCategories: () => setState(() => _selectedIndex = 1)),
      const ExploreScreen(),
      const ActivitiesScreen(),
      const SavedScreen(),
      ProfileScreen(onLogout: _onLogout),
    ];

    final mainShell = Scaffold(
      body: IndexedStack(index: _selectedIndex, children: destinations),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore_rounded),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Activities',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );

    final Widget currentScreen = switch (_stage) {
      _AppStage.splash => SplashScreen(
          key: const ValueKey('splash'),
          onFinished: _onSplashFinished,
        ),
      _AppStage.onboarding => OnboardingScreen(
          key: const ValueKey('onboarding'),
          onFinished: _onOnboardingFinished,
        ),
      _AppStage.login => LoginScreen(
          key: const ValueKey('login'),
          onLoginSuccess: () => setState(() => _stage = _AppStage.main),
        ),
      _AppStage.main => KeyedSubtree(
          key: const ValueKey('main'),
          child: mainShell,
        ),
    };

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => SavedProvider()..load()),
        ChangeNotifierProvider(create: (_) => ProgressProvider()..load()),
        ChangeNotifierProvider.value(value: _settingsProvider),
        ChangeNotifierProvider.value(value: _authProvider),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, _) => MaterialApp(
          title: AppConstants.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: settings.themeMode,
          home: AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: currentScreen,
          ),
        ),
      ),
    );
  }
}
