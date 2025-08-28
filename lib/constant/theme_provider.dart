import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isdarkemode = false;
  bool get isdarkemode => _isdarkemode;
  void themeToggle() {
    _isdarkemode = !_isdarkemode;
    notifyListeners();
  }

  ThemeMode get currentMode => isdarkemode ? ThemeMode.dark : ThemeMode.light;
}
