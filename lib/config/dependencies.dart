/// Composición de dependencias con get_it.
///
/// Único lugar (junto a `routing/app_router.dart`) donde se usa `getIt`.
library;

import 'package:drift_flutter/drift_flutter.dart';
import 'package:get_it/get_it.dart';

import '../data/repositories/ejercicio_repository.dart';
import '../data/repositories/ejercicio_repository_drift.dart';
import '../data/repositories/entrenamiento_repository.dart';
import '../data/repositories/entrenamiento_repository_drift.dart';
import '../data/repositories/medida_repository.dart';
import '../data/repositories/medida_repository_drift.dart';
import '../data/repositories/peso_repository.dart';
import '../data/repositories/peso_repository_drift.dart';
import '../data/repositories/preferencias_repository.dart';
import '../data/repositories/preferencias_repository_drift.dart';
import '../data/repositories/rutina_repository.dart';
import '../data/repositories/rutina_repository_drift.dart';
import '../data/services/database/app_database.dart';
import '../ui/ajustes/view_model/ajustes_cubit.dart';
import '../ui/app/view_model/idioma_cubit.dart';
import '../ui/asistencia/view_model/asistencia_cubit.dart';
import '../ui/dia_rutina/view_model/dia_rutina_cubit.dart';
import '../ui/ejercicio_form/view_model/ejercicio_form_cubit.dart';
import '../ui/ejercicios/view_model/ejercicios_cubit.dart';
import '../ui/entrenamiento/view_model/entrenamiento_cubit.dart';
import '../ui/medidas/view_model/medidas_cubit.dart';
import '../ui/peso/view_model/peso_cubit.dart';
import '../ui/progreso/view_model/progreso_cubit.dart';
import '../ui/rutina/view_model/rutina_cubit.dart';
import '../ui/rutina_form/view_model/rutina_form_cubit.dart';
import '../ui/zona_medida/view_model/zona_medida_cubit.dart';

/// Contenedor de dependencias de la app.
final getIt = GetIt.instance;

/// Registra los servicios, repositorios y Cubits.
void setupDependencies() {
  // Servicios
  getIt.registerLazySingleton<AppDatabase>(
    () => AppDatabase(driftDatabase(name: 'gym_coach')),
  );

  // Repositorios
  getIt
    ..registerLazySingleton<EjercicioRepository>(
      () => EjercicioRepositoryDrift(database: getIt()),
    )
    ..registerLazySingleton<PreferenciasRepository>(
      () => PreferenciasRepositoryDrift(database: getIt()),
    )
    ..registerLazySingleton<RutinaRepository>(
      () => RutinaRepositoryDrift(database: getIt()),
    )
    ..registerLazySingleton<EntrenamientoRepository>(
      () => EntrenamientoRepositoryDrift(database: getIt()),
    )
    ..registerLazySingleton<PesoRepository>(
      () => PesoRepositoryDrift(database: getIt()),
    )
    ..registerLazySingleton<MedidaRepository>(
      () => MedidaRepositoryDrift(database: getIt()),
    );

  // Cubits (uno nuevo por pantalla; IdiomaCubit, uno para toda la app)
  getIt
    ..registerFactory<IdiomaCubit>(
      () => IdiomaCubit(preferenciasRepository: getIt()),
    )
    ..registerFactory<EjerciciosCubit>(
      () => EjerciciosCubit(ejercicioRepository: getIt()),
    )
    ..registerFactory<EjercicioFormCubit>(
      () => EjercicioFormCubit(ejercicioRepository: getIt()),
    )
    ..registerFactory<AjustesCubit>(
      () => AjustesCubit(preferenciasRepository: getIt()),
    )
    ..registerFactory<RutinaCubit>(() => RutinaCubit(rutinaRepository: getIt()))
    ..registerFactory<EntrenamientoCubit>(
      () => EntrenamientoCubit(
        entrenamientoRepository: getIt(),
        rutinaRepository: getIt(),
        preferenciasRepository: getIt(),
      ),
    )
    ..registerFactory<ProgresoCubit>(
      () => ProgresoCubit(
        entrenamientoRepository: getIt(),
        preferenciasRepository: getIt(),
      ),
    )
    ..registerFactory<AsistenciaCubit>(
      () => AsistenciaCubit(
        rutinaRepository: getIt(),
        entrenamientoRepository: getIt(),
      ),
    )
    ..registerFactory<PesoCubit>(
      () => PesoCubit(pesoRepository: getIt(), preferenciasRepository: getIt()),
    )
    ..registerFactory<MedidasCubit>(
      () => MedidasCubit(
        medidaRepository: getIt(),
        preferenciasRepository: getIt(),
      ),
    )
    ..registerFactory<ZonaMedidaCubit>(
      () => ZonaMedidaCubit(
        medidaRepository: getIt(),
        preferenciasRepository: getIt(),
      ),
    )
    ..registerFactory<RutinaFormCubit>(
      () => RutinaFormCubit(rutinaRepository: getIt()),
    )
    ..registerFactory<DiaRutinaCubit>(
      () => DiaRutinaCubit(
        rutinaRepository: getIt(),
        preferenciasRepository: getIt(),
      ),
    );
}
