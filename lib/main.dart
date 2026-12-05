/// Arranque de GymCoach: dependencias, idiomas, tema y rutas.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'config/dependencies.dart';
import 'l10n/app_localizations.dart';
import 'l10n/resolver_idioma.dart';
import 'routing/app_router.dart';
import 'routing/route_names.dart';
import 'ui/app/view_model/idioma_cubit.dart';
import 'ui/app/view_model/idioma_state.dart';
import 'ui/core/themes/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(AppRouter.conProveedoresDeApp(const GymCoachApp()));
}

/// Raíz de la app. El idioma sale de `IdiomaCubit`: el elegido en Ajustes
/// o, con Idioma del sistema, el del móvil (RF-37, RF-38).
class GymCoachApp extends StatelessWidget {
  const GymCoachApp({
    this.onGenerateRoute = AppRouter.onGenerateRoute,
    this.initialRoute = RouteNames.home,
    super.key,
  });

  /// Rutas de la app (los tests pueden sustituirlas).
  final RouteFactory onGenerateRoute;
  final String initialRoute;

  @override
  Widget build(BuildContext context) => BlocBuilder<IdiomaCubit, IdiomaState>(
    builder: (context, state) => switch (state.status) {
      // Unos milisegundos al abrir: sin MaterialApp, para no mostrar un
      // instante otro idioma (plan §13, D-14).
      IdiomaStatus.cargando => ColoredBox(
        color: AppTheme.light.colorScheme.surface,
      ),
      IdiomaStatus.listo => MaterialApp(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        theme: AppTheme.light,
        locale: localeElegido(state.idioma),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        localeResolutionCallback: resolverIdioma,
        initialRoute: initialRoute,
        onGenerateRoute: onGenerateRoute,
      ),
    },
  );
}
