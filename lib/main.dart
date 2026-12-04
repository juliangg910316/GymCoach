/// Arranque de GymCoach: dependencias, idiomas, tema y rutas.
library;

import 'package:flutter/material.dart';

import 'config/dependencies.dart';
import 'l10n/app_localizations.dart';
import 'l10n/resolver_idioma.dart';
import 'routing/app_router.dart';
import 'routing/route_names.dart';
import 'ui/core/themes/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const GymCoachApp());
}

/// Raíz de la app.
class GymCoachApp extends StatelessWidget {
  const GymCoachApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
    theme: AppTheme.light,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    localeResolutionCallback: resolverIdioma,
    initialRoute: RouteNames.home,
    onGenerateRoute: AppRouter.onGenerateRoute,
  );
}
