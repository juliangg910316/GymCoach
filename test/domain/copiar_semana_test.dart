import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/copiar_semana.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';

void main() {
  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );
  const sentadilla = Ejercicio.predefinido(
    id: 2,
    tipo: EjercicioPredefinido.sentadilla,
  );

  const lunesS1 = DiaRutina(
    id: 10,
    semana: 1,
    diaSemana: 1,
    nombre: 'Pecho',
    ejercicios: [
      EjercicioPlanificado(
        ejercicio: banca,
        series: 4,
        repsObjetivo: 8,
        pesoObjetivoKg: 60,
      ),
      EjercicioPlanificado(ejercicio: sentadilla, series: 3, repsObjetivo: 10),
    ],
  );
  const juevesS1 = DiaRutina(
    id: 11,
    semana: 1,
    diaSemana: 4,
    ejercicios: [
      EjercicioPlanificado(ejercicio: sentadilla, series: 5, repsObjetivo: 5),
    ],
  );
  const martesS2 = DiaRutina(
    id: 12,
    semana: 2,
    diaSemana: 2,
    ejercicios: [
      EjercicioPlanificado(ejercicio: banca, series: 1, repsObjetivo: 1),
    ],
  );
  const dias = [lunesS1, juevesS1, martesS2];

  test('copia nombres, ejercicios, orden y valores, sin ids', () {
    final copia = copiarSemana(dias, origen: 1, destino: 2);
    expect(copia, [
      lunesS1.copyWith(id: null, semana: 2),
      juevesS1.copyWith(id: null, semana: 2),
    ]);
  });

  test('lo que había en el destino no se conserva en la copia', () {
    final copia = copiarSemana(dias, origen: 1, destino: 2);
    expect(copia.any((d) => d.diaSemana == 2), isFalse);
  });

  test('copiar una semana vacía deja el destino vacío', () {
    expect(copiarSemana(dias, origen: 3, destino: 4), isEmpty);
  });

  test('semanaTieneEntrenamiento', () {
    expect(semanaTieneEntrenamiento(dias, 1), isTrue);
    expect(semanaTieneEntrenamiento(dias, 2), isTrue);
    expect(semanaTieneEntrenamiento(dias, 3), isFalse);
  });

  test('Rutina.dia devuelve el día o uno de descanso', () {
    final rutina = Rutina(
      id: 1,
      nombre: 'Fuerza',
      tipo: TipoRutina.mensual,
      fechaInicio: DateTime(2025, 12, 29),
      dias: dias,
    );
    expect(rutina.dia(1, 1), lunesS1);
    final descanso = rutina.dia(1, 2);
    expect(descanso.esDescanso, isTrue);
    expect(descanso.semana, 1);
    expect(descanso.diaSemana, 2);
    expect(descanso.nombre, isNull);
    expect(lunesS1.esDescanso, isFalse);
  });
}
