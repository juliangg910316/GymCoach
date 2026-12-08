/// Construcción de las rutas y de sus Cubits.
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../config/dependencies.dart';
import '../domain/models/ejercicio.dart';
import '../domain/models/zona_medida.dart';
import '../ui/ajustes/view_model/ajustes_cubit.dart';
import '../ui/asistencia/view_model/asistencia_cubit.dart';
import '../ui/asistencia/widgets/asistencia_screen.dart';
import '../ui/cuerpo/widgets/cuerpo_screen.dart';
import '../ui/app/view_model/idioma_cubit.dart';
import '../ui/dia_rutina/view_model/dia_rutina_cubit.dart';
import '../ui/dia_rutina/widgets/dia_rutina_screen.dart';
import '../ui/ejercicio_form/view_model/ejercicio_form_cubit.dart';
import '../ui/ejercicio_form/widgets/ejercicio_form_screen.dart';
import '../ui/ejercicios/view_model/ejercicios_cubit.dart';
import '../ui/entrenamiento/view_model/entrenamiento_cubit.dart';
import '../ui/home/widgets/home_screen.dart';
import '../ui/medidas/view_model/medidas_cubit.dart';
import '../ui/peso/view_model/peso_cubit.dart';
import '../ui/progreso/view_model/progreso_cubit.dart';
import '../ui/progreso/widgets/progreso_screen.dart';
import '../ui/rutina/view_model/rutina_cubit.dart';
import '../ui/rutina_form/view_model/rutina_form_cubit.dart';
import '../ui/rutina_form/widgets/rutina_form_screen.dart';
import '../ui/selector_ejercicio/widgets/selector_ejercicio_screen.dart';
import '../ui/zona_medida/view_model/zona_medida_cubit.dart';
import '../ui/zona_medida/widgets/zona_medida_screen.dart';
import 'route_names.dart';

/// Router de rutas nombradas nativas.
abstract final class AppRouter {
  /// Envuelve la app con los Cubits de app, que viven por encima del
  /// `MaterialApp` (el del idioma, plan §13, D-13).
  static Widget conProveedoresDeApp(Widget app) =>
      BlocProvider(create: (_) => getIt<IdiomaCubit>()..cargar(), child: app);

  /// `onGenerateRoute` de la app.
  static Route<void>? onGenerateRoute(RouteSettings settings) =>
      switch (settings.name) {
        RouteNames.home => MaterialPageRoute(
          settings: settings,
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) => getIt<EntrenamientoCubit>()..cargar(),
              ),
              BlocProvider(create: (_) => getIt<RutinaCubit>()..cargar()),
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
        RouteNames.rutinaForm => MaterialPageRoute(
          settings: settings,
          builder: (_) {
            final editar = settings.arguments as bool? ?? false;
            return BlocProvider(
              create: (_) => getIt<RutinaFormCubit>()..cargar(editar: editar),
              child: RutinaFormScreen(editar: editar),
            );
          },
        ),
        RouteNames.diaRutina => MaterialPageRoute(
          settings: settings,
          builder: (_) {
            final (:semana, :diaSemana) =
                settings.arguments! as ({int semana, int diaSemana});
            return BlocProvider(
              create: (_) =>
                  getIt<DiaRutinaCubit>()
                    ..cargar(semana: semana, diaSemana: diaSemana),
              child: DiaRutinaScreen(semana: semana, diaSemana: diaSemana),
            );
          },
        ),
        RouteNames.asistencia => MaterialPageRoute<DateTime>(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (_) =>
                getIt<AsistenciaCubit>()
                  ..cargar(mes: settings.arguments! as DateTime),
            child: const AsistenciaScreen(),
          ),
        ),
        RouteNames.cuerpo => MaterialPageRoute(
          settings: settings,
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<PesoCubit>()..cargar()),
              BlocProvider(create: (_) => getIt<MedidasCubit>()..cargar()),
            ],
            child: const CuerpoScreen(),
          ),
        ),
        RouteNames.zonaMedida => switch (settings.arguments) {
          final ZonaMedida zona => MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => BlocProvider(
              create: (_) => getIt<ZonaMedidaCubit>()..cargar(zona),
              child: const ZonaMedidaScreen(),
            ),
          ),
          _ => null,
        },
        RouteNames.progreso => switch (settings.arguments) {
          final Ejercicio ejercicio => MaterialPageRoute<void>(
            settings: settings,
            builder: (_) => BlocProvider(
              create: (_) => getIt<ProgresoCubit>()..cargar(ejercicio),
              child: const ProgresoScreen(),
            ),
          ),
          _ => null,
        },
        RouteNames.selectorEjercicio => MaterialPageRoute<Ejercicio>(
          settings: settings,
          builder: (_) => BlocProvider(
            create: (_) => getIt<EjerciciosCubit>()..cargar(),
            child: const SelectorEjercicioScreen(),
          ),
        ),
        _ => null,
      };
}
