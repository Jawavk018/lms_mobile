import 'package:flutter/material.dart';

class Variable extends ChangeNotifier {
  bool get isCenterFabShow => _isCenterFabShow;

  bool _isCenterFabShow = true;

  bool _darkTheme = false;
  bool get darkTheme => _darkTheme;

  bool get isDarkTheme => _isDarkTheme;
  bool _isDarkTheme = true;

  void isShow() {
    _isCenterFabShow = true;
    notifyListeners();
  }

  void isHide() {
    _isCenterFabShow = false;
    notifyListeners();
  }

  void changeTheme(bool isdark) {
    if (isdark == true) {
      _darkTheme = false;
    } else {
      _darkTheme = true;
    }
    notifyListeners();
  }

  void isDarkThemes(bool isDarkTheme) {
    _isDarkTheme = isDarkTheme;

    notifyListeners();
  }
}
