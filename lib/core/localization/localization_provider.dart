import 'package:flutter/material.dart';
import 'package:movies_app/core/localization/app_strings.dart';

class LocalizationProvider extends ChangeNotifier {

  Locale _locale = AppStrings.localeFromCode(AppStrings.langEn);

  Locale get locale => _locale;


  TextDirection get textDirection => _locale.languageCode == AppStrings.langAr
      ? TextDirection.rtl
      : TextDirection.ltr;


  String t(String key) {
    return AppStrings.get(key, _locale.languageCode);
  }


  void setLocale(Locale locale) {

    if (_locale == locale) return;


    if (locale.languageCode != AppStrings.langEn &&
        locale.languageCode != AppStrings.langAr) {
      return;
    }

    _locale = locale;
    notifyListeners();
  }


  void setLanguageCode(String code) {
    setLocale(AppStrings.localeFromCode(code));
  }


  void toggleLanguage() {
    if (_locale.languageCode == AppStrings.langEn) {
      setLanguageCode(AppStrings.langAr);
    } else {
      setLanguageCode(AppStrings.langEn);
    }
  }


  String translateGenre(String genre) {
    final key = 'genre_${genre.toLowerCase().replaceAll(' ', '-')}';
    return t(key);
  }
}
