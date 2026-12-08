import 'package:gym_coach/data/repositories/entrenamiento_repository.dart';
import 'package:gym_coach/domain/entrenamiento_del_dia.dart';
import 'package:gym_coach/domain/fechas.dart';
import 'package:gym_coach/domain/models/entrenamiento.dart';
import 'package:gym_coach/domain/models/sesion_ejercicio.dart';
import 'package:gym_coach/utils/result.dart';

/// Repositorio de entrenamientos en memoria para los tests.
class FakeEntrenamientoRepository implements EntrenamientoRepository {
  /// Entrenamientos guardados, por fecha `yyyy-MM-dd`.
  final Map<String, Entrenamiento> guardados = {};

  bool fallarObtener = false;
  bool fallarGuardar = false;
  bool fallarUltimasVeces = false;
  bool fallarDiasEntrenados = false;
  bool fallarSesiones = false;

  /// Veces que se ha llamado a [sesiones].
  int llamadasSesiones = 0;

  /// Veces que se ha llamado a [diasEntrenados].
  int llamadasDiasEntrenados = 0;

  /// Entrenamientos recibidos en [guardar], en orden (también los que
  /// fallan).
  final List<Entrenamiento> llamadasGuardar = [];

  /// Si no es `null`, [guardar] espera a este futuro antes de terminar
  /// (para comprobar que los guardados van en orden).
  Future<void>? retrasoGuardar;

  @override
  Future<Result<Entrenamiento?>> obtener(DateTime dia) async {
    if (fallarObtener) return Result.error(Exception('obtener'));
    return Result.ok(guardados[aTextoIso(dia)]);
  }

  @override
  Future<Result<void>> guardar(Entrenamiento entrenamiento) async {
    llamadasGuardar.add(entrenamiento);
    if (retrasoGuardar case final retraso?) await retraso;
    if (fallarGuardar) return Result.error(Exception('guardar'));
    // Como en la base de datos: el peso sin escribir se guarda como 0.
    guardados[aTextoIso(entrenamiento.dia)] = entrenamiento.copyWith(
      ejercicios: [
        for (final e in entrenamiento.ejercicios)
          e.copyWith(
            series: [
              for (final s in e.series) s.copyWith(pesoKg: s.pesoKg ?? 0),
            ],
          ),
      ],
    );
    return const Result.ok(null);
  }

  @override
  Future<Result<Map<int, UltimaVez>>> ultimasVeces({
    required List<int> ejercicioIds,
    required DateTime antesDe,
  }) async {
    if (fallarUltimasVeces) return Result.error(Exception('ultimasVeces'));
    final anteriores =
        guardados.values.where((e) => diasEntre(e.dia, antesDe) > 0).toList()
          ..sort((a, b) => diasEntre(a.dia, b.dia));
    final resultado = <int, UltimaVez>{};
    for (final id in ejercicioIds) {
      for (final e in anteriores.reversed) {
        final series = seriesDeUltimaVez(e, id);
        if (series.isNotEmpty) {
          resultado[id] = UltimaVez(dia: e.dia, series: series);
          break;
        }
      }
    }
    return Result.ok(resultado);
  }

  @override
  Future<Result<Set<DateTime>>> diasEntrenados({
    required DateTime hasta,
  }) async {
    llamadasDiasEntrenados++;
    if (fallarDiasEntrenados) return Result.error(Exception('dias'));
    return Result.ok({
      for (final e in guardados.values)
        if (diasEntre(e.dia, hasta) >= 0 && esDiaEntrenado(e)) e.dia,
    });
  }

  @override
  Future<Result<Map<int, List<SesionEjercicio>>>> sesiones({
    required List<int> ejercicioIds,
  }) async {
    llamadasSesiones++;
    if (fallarSesiones) return Result.error(Exception('sesiones'));
    final porFecha = guardados.values.toList()
      ..sort((a, b) => diasEntre(b.dia, a.dia));
    final resultado = <int, List<SesionEjercicio>>{};
    for (final id in ejercicioIds.toSet()) {
      final lista = [
        for (final e in porFecha)
          if (seriesDeUltimaVez(e, id) case final series when series.isNotEmpty)
            SesionEjercicio(dia: e.dia, series: series),
      ];
      if (lista.isNotEmpty) resultado[id] = lista;
    }
    return Result.ok(resultado);
  }
}
