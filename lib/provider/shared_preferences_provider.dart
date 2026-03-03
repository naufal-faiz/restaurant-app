import 'package:flutter/widgets.dart';
import 'package:seru_food/service/shared_preferences_service.dart';
import 'package:seru_food/utils/theme_state.dart';

class SharedPreferencesProvider extends ChangeNotifier {
  final SharedPreferencesService _sharedPreferencesService;

  SharedPreferencesProvider(this._sharedPreferencesService);

  ThemeState get themeState => _sharedPreferencesService.getThemeState();

  set themeState(ThemeState value) {
    _sharedPreferencesService.setThemeState(value);
    notifyListeners();
  }

  bool get isDailyNotificationEnabled =>
      _sharedPreferencesService.getDailyNotificationState();

  set isDailyNotificationEnabled(bool value) {
    _sharedPreferencesService.setDailyNotificationState(value);
    notifyListeners();
  }
}
