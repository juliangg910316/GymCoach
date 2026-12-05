import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gym_coach/l10n/app_localizations.dart';
import 'package:gym_coach/ui/app/view_model/idioma_cubit.dart';

import '../fakes/fake_preferencias_repository.dart';

/// Envuelve [hijo] en una app con los textos del idioma [locale].
///
/// [onGenerateRoute] permite sustituir las rutas nombradas por pantallas
/// de prueba. Como en la app, hay un `IdiomaCubit` por encima del
/// `MaterialApp`, con [preferencias] (o un fake nuevo); aquí no decide el
/// idioma, que fija [locale].
Widget appDePrueba(
  Widget hijo, {
  Locale locale = const Locale('es'),
  RouteFactory? onGenerateRoute,
  FakePreferenciasRepository? preferencias,
}) => BlocProvider(
  create: (_) => IdiomaCubit(
    preferenciasRepository: preferencias ?? FakePreferenciasRepository(),
  )..cargar(),
  child: MaterialApp(
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: hijo,
    onGenerateRoute: onGenerateRoute,
  ),
);
