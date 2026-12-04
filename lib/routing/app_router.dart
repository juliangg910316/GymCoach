/// Construcción de las rutas y de sus Cubits.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../config/dependencies.dart';
import '../ui/ajustes/view_model/ajustes_cubit.dart';
import '../ui/ejercicio_form/view_model/ejercicio_form_cubit.dart';
import '../ui/ejercicio_form/widgets/ejercicio_form_screen.dart';
import '../ui/ejercicios/view_model/ejercicios_cubit.dart';
import '../ui/home/widgets/home_screen.dart';
import 'route_names.dart';

/// Router de rutas nombradas nativas.
abstract final class AppRouter {
  /// `onGenerateRoute` de la app.
  static Route<void>? onGenerateRoute(RouteSettings settings) =>
      switch (settings.name) {
        RouteNames.home => MaterialPageRoute(
          settings: settings,
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<EjerciciosCubit>()..cargar()),
              BlocProvider(create: (_) => getIt<AjustesCubit>()..cargar()),
            ],
            child: const HomeScreen(),
          ),
        ),
        RouteNames.ejercicioForm => MaterialPageRoute(
          settings: settings,
          builder: (_) {
            final id = settings.arguments as int?;
            return BlocProvider(
              create: (_) => getIt<EjercicioFormCubit>()..cargar(id),
              child: EjercicioFormScreen(id: id),
            );
          },
        ),
        _ => null,
      };
}
