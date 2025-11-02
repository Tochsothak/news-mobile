import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  LocaleProvider() {
    loadFromPrefs();
  }

  void setLocale(Locale locale) {
    _locale = locale;

    saveToPrefs();
    notifyListeners();
  }

  saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('locale', _locale.languageCode);
  }

  loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    _locale = Locale(prefs.getString('locale') ?? 'en');
    notifyListeners();
  }
}
