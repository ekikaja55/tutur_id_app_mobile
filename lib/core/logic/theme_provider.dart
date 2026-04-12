// lib/core/logic/theme_provider.dart

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDark; // Tidak kita kasih nilai awal dulu di sini

  // CONSTRUCTOR: Sekarang dia minta 'isDark' saat dibuat
  ThemeProvider(this._isDark);

  bool get isDark => _isDark;

  ThemeMode get themeMode => _isDark ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme() async {
    _isDark = !_isDark;

    // Simpan ke "Gudang" HP agar tidak kereset
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_dark', _isDark);

    notifyListeners();
  }
}
