import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' as intl;

class L10n {
  L10n(this.localeName);
  final String localeName;

  static const LocalizationsDelegate<L10nDelegate> delegate = L10nDelegate();
}

class L10nDelegate extends LocalizationsDelegate<L10nDelegate> {
  const L10nDelegate();

  @override
  bool isSupported(Locale locale) => ['ar', 'en'].contains(locale.languageCode);

  @override
  Future<L10nDelegate> load(Locale locale) async {
    intl.Intl.defaultLocale = locale.languageCode;
    return const L10nDelegate();
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<L10nDelegate> old) => false;
}
