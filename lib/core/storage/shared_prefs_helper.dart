import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  final SharedPreferences _prefs;
  
  static const String _themeKey = 'is_dark_mode';

  SharedPrefsHelper(this._prefs);

  Future<void> setDarkMode(bool isDark) async {
    await _prefs.setBool(_themeKey, isDark);
  }

  bool? getDarkMode() {
    return _prefs.getBool(_themeKey);
  }
}
