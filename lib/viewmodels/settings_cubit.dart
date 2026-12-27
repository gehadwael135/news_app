import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef Settings = ({bool dark, String lang});

class SettingsCubit extends Cubit<Settings> {
  SettingsCubit(this._prefs)
      : super((
          dark: _prefs.getBool('dark') ?? false,
          lang: _prefs.getString('lang') ?? 'en',
        ));

  final SharedPreferences _prefs;

  void toggleTheme() {
    _prefs.setBool('dark', !state.dark);
    emit((dark: !state.dark, lang: state.lang));
  }

  void toggleLanguage() {
    final lang = state.lang == 'en' ? 'ar' : 'en';
    _prefs.setString('lang', lang);
    emit((dark: state.dark, lang: lang));
  }
}
