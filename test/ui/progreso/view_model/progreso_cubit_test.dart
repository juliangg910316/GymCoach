import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/entrenamiento.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/domain/periodo_grafica.dart';
import 'package:gym_coach/domain/progreso.dart';
import 'package:gym_coach/ui/progreso/view_model/progreso_cubit.dart';
import 'package:gym_coach/ui/progreso/view_model/progreso_state.dart';

import '../../../fakes/fake_entrenamiento_repository.dart';
import '../../../fakes/fake_preferencias_repository.dart';

void main() {
  DateTime ahora() => DateTime(2026, 1, 22, 8);
  DateTime ene(int d) => DateTime(2026, 1, d);
  Serie s(double kg, int reps) => Serie(pesoKg: kg, reps: reps, hecha: true);
  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );

  late FakeEntrenamientoRepository entrenamientos;
  late FakePreferenciasRepository preferencias;

  Entrenamiento dia(DateTime d, List<Serie> series) => Entrenamiento(
    dia: d,
    ejercicios: [EjercicioRealizado(ejercicio: banca, series: series)],
  );

  setUp(() {
    entrenamientos = FakeEntrenamientoRepository();
    for (final e in [
      dia(DateTime(2025, 9, 1), [s(50, 8)]),
      dia(ene(8), [s(60, 8), s(60, 8), s(57.5, 7)]),
      dia(ene(15), [s(62.5, 6), s(60, 8), const Serie(pesoKg: 65, reps: 5)]),
      dia(ene(22), [s(65, 3), s(60, 10)]),
    ]) {
      entrenamientos.guardados[e.dia.toIso8601String().substring(0, 10)] = e;
    }
    preferencias = FakePreferenciasRepository(const Preferencias());
  });

  ProgresoCubit nuevo() => ProgresoCubit(
    entrenamientoRepository: entrenamientos,
    preferenciasRepository: preferencias,
    ahora: ahora,
  );

  test('carga las sesiones, los récords, los puntos y el historial', () async {
    final cubit = nuevo();
    expect(cubit.state.status, ProgresoStatus.cargando);
    await cubit.cargar(banca);
    final st = cubit.state;
    expect(st.status, ProgresoStatus.listo);
    expect(st.ejercicio, banca);
    expect(st.hoy, ene(22));
    expect(st.unidad, UnidadPeso.kg);
    expect(st.periodo, PeriodoGrafica.dias90);
    expect(st.sesiones.map((x) => x.dia), [
      DateTime(2025, 9, 1),
      ene(8),
      ene(15),
      ene(22),
    ]);
    final r = st.records! as RecordsConPeso;
    expect(r.pesoMaximo.serie, s(65, 3));
    expect(r.mayorVolumen.dia, ene(8));
    expect(st.esDePesoCorporal, isFalse);
    // 90 días: sin la sesión de septiembre.
    expect([for (final p in st.puntos) p.valor], [60, 62.5, 65]);
    expect(st.historial.first.dia, ene(22));
    expect(st.historial, hasLength(4));
  });

  test('cambiarPeriodo a Todo incluye septiembre', () async {
    final cubit = nuevo();
    await cubit.cargar(banca);
    cubit.cambiarPeriodo(PeriodoGrafica.todo);
    expect(cubit.state.puntos, hasLength(4));
    cubit.cambiarPeriodo(PeriodoGrafica.dias30);
    expect(cubit.state.puntos, hasLength(3));
  });

  test('en lb, los puntos se convierten', () async {
    preferencias = FakePreferenciasRepository(
      const Preferencias(unidadPeso: UnidadPeso.lb),
    );
    final cubit = nuevo();
    await cubit.cargar(banca);
    expect(cubit.state.unidad, UnidadPeso.lb);
    expect(cubit.state.puntos.last.valor, closeTo(143.3, 0.01));
  });

  test('peso corporal: puntos en repeticiones, sin convertir', () async {
    const dominadas = Ejercicio.predefinido(
      id: 2,
      tipo: EjercicioPredefinido.dominadas,
    );
    entrenamientos.guardados['2026-01-20'] = Entrenamiento(
      dia: ene(20),
      ejercicios: [
        EjercicioRealizado(ejercicio: dominadas, series: [s(0, 10), s(0, 6)]),
      ],
    );
    preferencias = FakePreferenciasRepository(
      const Preferencias(unidadPeso: UnidadPeso.lb),
    );
    final cubit = nuevo();
    await cubit.cargar(dominadas);
    expect(cubit.state.esDePesoCorporal, isTrue);
    expect([for (final p in cubit.state.puntos) p.valor], [10]);
  });

  test('sin sesiones: listo y vacío', () async {
    const sentadilla = Ejercicio.predefinido(
      id: 3,
      tipo: EjercicioPredefinido.sentadilla,
    );
    final cubit = nuevo();
    await cubit.cargar(sentadilla);
    expect(cubit.state.status, ProgresoStatus.listo);
    expect(cubit.state.sesiones, isEmpty);
    expect(cubit.state.records, isNull);
  });

  test('si falla, error; al recargar se recupera', () async {
    entrenamientos.fallarSesiones = true;
    final cubit = nuevo();
    await cubit.cargar(banca);
    expect(cubit.state.status, ProgresoStatus.error);
    expect(cubit.state.ejercicio, banca);
    entrenamientos.fallarSesiones = false;
    await cubit.cargar(banca);
    expect(cubit.state.status, ProgresoStatus.listo);
  });

  test('si fallan las preferencias, error', () async {
    preferencias.fallarObtener = true;
    final cubit = nuevo();
    await cubit.cargar(banca);
    expect(cubit.state.status, ProgresoStatus.error);
  });
}
