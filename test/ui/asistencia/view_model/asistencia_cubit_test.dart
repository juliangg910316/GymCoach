import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/asistencia.dart';
import 'package:gym_coach/domain/fechas.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/entrenamiento.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/ui/asistencia/view_model/asistencia_cubit.dart';
import 'package:gym_coach/ui/asistencia/view_model/asistencia_state.dart';

import '../../../fakes/fake_entrenamiento_repository.dart';
import '../../../fakes/fake_rutina_repository.dart';

void main() {
  // Ejemplo de la spec: rutina L-X-V desde el lunes 5 de enero de 2026;
  // hoy, jueves 22 de enero.
  DateTime ahora() => DateTime(2026, 1, 22, 18, 30);
  DateTime ene(int d) => DateTime(2026, 1, d);

  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );
  DiaRutina dia(int diaSemana) => DiaRutina(
    semana: 1,
    diaSemana: diaSemana,
    ejercicios: const [
      EjercicioPlanificado(ejercicio: banca, series: 3, repsObjetivo: 10),
    ],
  );
  final rutina = Rutina(
    id: 1,
    nombre: 'LXV',
    tipo: TipoRutina.semanal,
    fechaInicio: ene(5),
    dias: [dia(1), dia(3), dia(5)],
  );

  late FakeRutinaRepository rutinas;
  late FakeEntrenamientoRepository entrenamientos;

  void entrenar(DateTime d, {bool hecha = true}) =>
      entrenamientos.guardados[aTextoIso(d)] = Entrenamiento(
        dia: d,
        ejercicios: [
          EjercicioRealizado(
            ejercicio: banca,
            series: [Serie(pesoKg: 60, reps: 8, hecha: hecha)],
          ),
        ],
      );

  setUp(() {
    rutinas = FakeRutinaRepository(rutina);
    entrenamientos = FakeEntrenamientoRepository();
    for (final d in [5, 7, 9, 12, 16, 17, 19, 21]) {
      entrenar(ene(d));
    }
    entrenar(ene(14), hecha: false); // Guardado sin series hechas: falta.
  });

  AsistenciaCubit nuevo() => AsistenciaCubit(
    rutinaRepository: rutinas,
    entrenamientoRepository: entrenamientos,
    ahora: ahora,
  );

  EstadoDia? estadoEn(AsistenciaState s, DateTime d) => s.semanas
      .expand((semana) => semana)
      .whereType<DiaCalendario>()
      .where((c) => c.dia == d)
      .firstOrNull
      ?.estado;

  test('carga el mes pedido con el resumen, 4 semanas y racha', () async {
    final cubit = nuevo();
    expect(cubit.state.status, AsistenciaStatus.cargando);
    await cubit.cargar(mes: ene(14));
    final s = cubit.state;
    expect(s.status, AsistenciaStatus.listo);
    expect(s.hoy, ene(22));
    expect(s.mes, ene(1));
    expect(s.semanas, hasLength(5));
    expect(estadoEn(s, ene(5)), EstadoDia.entrenado);
    expect(estadoEn(s, ene(14)), EstadoDia.falta);
    expect(estadoEn(s, ene(17)), EstadoDia.extra);
    expect(estadoEn(s, ene(23)), EstadoDia.previsto);
    expect(
      s.resumenMes,
      const ResumenMes(
        adherencia: Adherencia(previstos: 8, entrenados: 7),
        faltas: 1,
        extras: 1,
      ),
    );
    // Del 26 de diciembre al 22 de enero: los mismos 8 días previstos.
    expect(s.adherencia4Semanas, const Adherencia(previstos: 8, entrenados: 7));
    expect(s.racha, 0);
    expect(s.sinDatos, isFalse);
    expect(s.puedeAvanzarMes, isFalse);
    await cubit.close();
  });

  test('cambia de mes sin volver a leer, con tope en el de hoy', () async {
    final cubit = nuevo();
    await cubit.cargar(mes: ene(22));
    expect(entrenamientos.llamadasDiasEntrenados, 1);

    cubit.mesAnterior();
    expect(cubit.state.mes, DateTime(2025, 12, 1));
    expect(cubit.state.puedeAvanzarMes, isTrue);
    expect(cubit.state.resumenMes.adherencia.porcentaje, isNull);
    // Las 4 semanas y la racha no cambian al cambiar de mes.
    expect(
      cubit.state.adherencia4Semanas,
      const Adherencia(previstos: 8, entrenados: 7),
    );

    cubit.mesSiguiente();
    expect(cubit.state.mes, ene(1));
    cubit.mesSiguiente();
    expect(cubit.state.mes, ene(1));
    expect(entrenamientos.llamadasDiasEntrenados, 1);
    await cubit.close();
  });

  test('sin rutina ni días entrenados: sinDatos', () async {
    rutinas.rutina = null;
    entrenamientos.guardados.clear();
    final cubit = nuevo();
    await cubit.cargar(mes: ene(22));
    expect(cubit.state.status, AsistenciaStatus.listo);
    expect(cubit.state.sinDatos, isTrue);
    await cubit.close();
  });

  test('sin rutina pero con entrenamientos: no es sinDatos', () async {
    rutinas.rutina = null;
    final cubit = nuevo();
    await cubit.cargar(mes: ene(22));
    expect(cubit.state.sinDatos, isFalse);
    expect(cubit.state.resumenMes.extras, 8);
    await cubit.close();
  });

  test('error al leer la rutina o los días', () async {
    rutinas.fallarObtener = true;
    final cubit = nuevo();
    await cubit.cargar(mes: ene(22));
    expect(cubit.state.status, AsistenciaStatus.error);
    expect(cubit.state.mes, ene(1)); // Para Reintentar.

    rutinas.fallarObtener = false;
    entrenamientos.fallarDiasEntrenados = true;
    await cubit.cargar(mes: ene(22));
    expect(cubit.state.status, AsistenciaStatus.error);

    entrenamientos.fallarDiasEntrenados = false;
    await cubit.cargar(mes: ene(22));
    expect(cubit.state.status, AsistenciaStatus.listo);
    await cubit.close();
  });

  test(
    'al recargar tras cambiar la rutina, se recalculan las faltas',
    () async {
      final cubit = nuevo();
      await cubit.cargar(mes: ene(22));
      expect(cubit.state.resumenMes.faltas, 1);

      // Se quita el miércoles: el 14 deja de ser falta y el 7 y el 21 pasan a
      // extra.
      rutinas.rutina = rutina.copyWith(dias: [dia(1), dia(5)]);
      await cubit.cargar(mes: ene(22));
      expect(estadoEn(cubit.state, ene(14)), EstadoDia.ninguno);
      expect(estadoEn(cubit.state, ene(21)), EstadoDia.extra);
      expect(cubit.state.resumenMes.faltas, 0);
      expect(cubit.state.resumenMes.extras, 3);
      expect(cubit.state.racha, 2);
      await cubit.close();
    },
  );
}
