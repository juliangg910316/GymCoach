import 'package:flutter/material.dart';
import 'package:gym_coach/l10n/app_localizations.dart';

/// Envuelve [hijo] en una app con los textos del idioma [locale].
Widget appDePrueba(Widget hijo, {Locale locale = const Locale('es')}) =>
    MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: hijo,
    );
