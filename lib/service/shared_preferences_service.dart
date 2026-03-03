import 'package:seru_food/utils/theme_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  final SharedPreferences _sharedPreferences;

  SharedPreferencesService(this._sharedPreferences);

  static const String _themeStateKey = 'theme_state';

  Future<void> setThemeState(ThemeState themeState) async {
    await _sharedPreferences.setString(_themeStateKey, themeState.name);
  }

  ThemeState getThemeState() {
    final themeString = _sharedPreferences.getString(_themeStateKey);
    if (themeString == null) return ThemeState.system;

    return ThemeState.values.firstWhere(
      (element) => element.name == themeString,
      orElse: () => ThemeState.system,
    );
  }

  static const String _dailyNotificationKey = 'daily_notification';

  Future<void> setDailyNotificationState(bool value) async {
    await _sharedPreferences.setBool(_dailyNotificationKey, value);
  }

  bool getDailyNotificationState() {
    return _sharedPreferences.getBool(_dailyNotificationKey) ?? false;
  }
}
