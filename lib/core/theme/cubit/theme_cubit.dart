import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '../../storage/shared_prefs_helper.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  final SharedPrefsHelper _sharedPrefsHelper;

  ThemeCubit(this._sharedPrefsHelper) : super(const ThemeState(ThemeMode.system)) {
    _loadTheme();
  }

  void _loadTheme() {
    final isDark = _sharedPrefsHelper.getDarkMode();
    if (isDark != null) {
      emit(ThemeState(isDark ? ThemeMode.dark : ThemeMode.light));
    }
  }

  Future<void> toggleTheme() async {
    final isDark = state.themeMode == ThemeMode.dark;
    final newMode = isDark ? ThemeMode.light : ThemeMode.dark;
    
    await _sharedPrefsHelper.setDarkMode(!isDark);
    emit(ThemeState(newMode));
  }
}
