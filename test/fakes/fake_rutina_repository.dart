import 'package:gym_coach/data/repositories/rutina_repository.dart';
import 'package:gym_coach/domain/copiar_semana.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/utils/result.dart';

/// Repositorio de la rutina en memoria para los tests.
class FakeRutinaRepository implements RutinaRepository {
  FakeRutinaRepository([this.rutina]);

  Rutina? rutina;
  bool fallarObtener = false;
  bool fallarGuardar = false;
  bool fallarCopiar = false;
  bool fallarBorrar = false;

  /// Número de veces que se ha llamado a [obtener].
  int vecesObtenido = 0;

  int _siguienteId = 1;

  @override
  Future<Result<Rutina?>> obtener() async {
    vecesObtenido++;
    if (fallarObtener) return Result.error(Exception('obtener'));
    return Result.ok(rutina);
  }

  @override
  Future<Result<Rutina>> crear({
    required String nombre,
    required TipoRutina tipo,
    required DateTime fechaInicio,
  }) async {
    if (fallarGuardar) return Result.error(Exception('crear'));
    final nueva = Rutina(
      id: _siguienteId++,
      nombre: nombre.trim(),
      tipo: tipo,
      fechaInicio: fechaInicio,
    );
    rutina = nueva;
    return Result.ok(nueva);
  }

  @override
  Future<Result<Rutina>> editar({
    required String nombre,
    required DateTime fechaInicio,
  }) async {
    final actual = rutina;
    if (fallarGuardar || actual == null) {
      return Result.error(Exception('editar'));
    }
    final editada = actual.copyWith(
      nombre: nombre.trim(),
      fechaInicio: fechaInicio,
    );
    rutina = editada;
    return Result.ok(editada);
  }

  @override
  Future<Result<void>> guardarDia({
    required int semana,
    required int diaSemana,
    String? nombre,
    required List<EjercicioPlanificado> ejercicios,
  }) async {
    final actual = rutina;
    if (fallarGuardar || actual == null) {
      return Result.error(Exception('guardarDia'));
    }
    rutina = actual.copyWith(
      dias: _conDia(actual.dias, semana, diaSemana, nombre, ejercicios),
    );
    return const Result.ok(null);
  }

  @override
  Future<Result<void>> copiarSemanaAnterior(int semana) async {
    final actual = rutina;
    if (fallarCopiar || actual == null) {
      return Result.error(Exception('copiar'));
    }
    final copia = copiarSemana(
      actual.dias,
      origen: semana - 1,
      destino: semana,
    );
    rutina = actual.copyWith(
      dias: [...actual.dias.where((d) => d.semana != semana), ...copia],
    );
    return const Result.ok(null);
  }

  @override
  Future<Result<void>> borrar() async {
    if (fallarBorrar) return Result.error(Exception('borrar'));
    rutina = null;
    return const Result.ok(null);
  }

  List<DiaRutina> _conDia(
    List<DiaRutina> dias,
    int semana,
    int diaSemana,
    String? nombre,
    List<EjercicioPlanificado> ejercicios,
  ) => [
    ...dias.where((d) => d.semana != semana || d.diaSemana != diaSemana),
    if (ejercicios.isNotEmpty)
      DiaRutina(
        id: _siguienteId++,
        semana: semana,
        diaSemana: diaSemana,
        nombre: nombre,
        ejercicios: ejercicios,
      ),
  ];
}
