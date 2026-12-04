import 'package:flutter/material.dart';
import 'package:gym_coach/l10n/app_localizations.dart';

/// Envuelve [hijo] en una app con los textos del idioma [locale].
///
/// [onGenerateRoute] permite sustituir las rutas nombradas por pantallas
/// de prueba.
Widget appDePrueba(
  Widget hijo, {
  Locale locale = const Locale('es'),
  RouteFactory? onGenerateRoute,
}) => MaterialApp(
  locale: locale,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: hijo,
  onGenerateRoute: onGenerateRoute,
);
