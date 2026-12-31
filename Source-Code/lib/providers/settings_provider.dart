import 'package:material_ui/material_ui.dart';

import '../services/storage_service.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsProvider({this.storage = const StorageService()});

  static const String _themeKey = 'bazario_theme_mode';
  static const String _notificationsKey = 'bazario_notifications_enabled';

  final StorageService storage;

  ThemeMode _themeMode = ThemeMode.light;
  bool _notificationsEnabled = true;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;
  bool get notificationsEnabled => _notificationsEnabled;

  Future<void> load() async {
    final themeRaw = await storage.readString(_themeKey);
    if (themeRaw == 'dark') {
      _themeMode = ThemeMode.dark;
    } else if (themeRaw == 'light') {
      _themeMode = ThemeMode.light;
    }

    final notifRaw = await storage.readString(_notificationsKey);
    if (notifRaw != null) {
      _notificationsEnabled = notifRaw == 'true';
    }
    notifyListeners();
  }

  Future<void> setDarkMode(bool enabled) async {
    _themeMode = enabled ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
    await storage.saveString(_themeKey, enabled ? 'dark' : 'light');
  }

  Future<void> setNotificationsEnabled(bool enabled) async {
    _notificationsEnabled = enabled;
    notifyListeners();
    await storage.saveString(_notificationsKey, enabled.toString());
  }
}
