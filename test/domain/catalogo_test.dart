import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/catalogo.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';

void main() {
  const nombresEs = {
    EjercicioPredefinido.pressBanca: 'Press de banca',
    EjercicioPredefinido.aperturasMancuernas: 'Aperturas con mancuernas',
    EjercicioPredefinido.pressMilitar: 'Press militar',
    EjercicioPredefinido.pajaros: 'Pájaros',
    EjercicioPredefinido.elevacionesLaterales: 'Elevaciones laterales',
    EjercicioPredefinido.sentadilla: 'Sentadilla',
    EjercicioPredefinido.dominadas: 'Dominadas',
  };

  String nombreDe(Ejercicio e) => switch (e) {
    Predefinido(:final tipo) => nombresEs[tipo]!,
    Propio(:final nombre) => nombre,
  };

  final ejercicios = <Ejercicio>[
    const Ejercicio.predefinido(id: 1, tipo: EjercicioPredefinido.sentadilla),
    const Ejercicio.predefinido(id: 2, tipo: EjercicioPredefinido.pressMilitar),
    const Ejercicio.predefinido(id: 3, tipo: EjercicioPredefinido.pressBanca),
    const Ejercicio.predefinido(id: 4, tipo: EjercicioPredefinido.pajaros),
    const Ejercicio.predefinido(
      id: 5,
      tipo: EjercicioPredefinido.elevacionesLaterales,
    ),
    const Ejercicio.predefinido(
      id: 6,
      tipo: EjercicioPredefinido.aperturasMancuernas,
    ),
    const Ejercicio.propio(
      id: 7,
      nombre: 'Ábdominal raro',
      grupo: GrupoMuscular.pecho,
    ),
    const Ejercicio.predefinido(id: 8, tipo: EjercicioPredefinido.dominadas),
  ];

  List<String> nombres(List<SeccionCatalogo> secciones) => [
    for (final s in secciones)
      for (final e in s.entradas) e.nombre,
  ];

  List<GrupoMuscular> grupos(List<SeccionCatalogo> secciones) => [
    for (final s in secciones) s.grupo,
  ];

  test('agrupa en el orden de la spec y ordena alfabéticamente con tildes', () {
    final secciones = catalogoVisible(
      ejercicios: ejercicios,
      nombreDe: nombreDe,
    );

    expect(grupos(secciones), [
      GrupoMuscular.pecho,
      GrupoMuscular.espalda,
      GrupoMuscular.hombros,
      GrupoMuscular.piernas,
    ]);
    expect(nombres(secciones), [
      'Ábdominal raro',
      'Aperturas con mancuernas',
      'Press de banca',
      'Dominadas',
      'Elevaciones laterales',
      'Pájaros',
      'Press militar',
      'Sentadilla',
    ]);
  });

  test('cada entrada lleva su ejercicio', () {
    final secciones = catalogoVisible(
      ejercicios: ejercicios,
      nombreDe: nombreDe,
    );
    expect(secciones.first.entradas.first.ejercicio.id, 7);
  });

  test('busca por nombre sin mayúsculas ni tildes', () {
    expect(
      nombres(
        catalogoVisible(
          ejercicios: ejercicios,
          nombreDe: nombreDe,
          consulta: 'press',
        ),
      ),
      ['Press de banca', 'Press militar'],
    );
    expect(
      nombres(
        catalogoVisible(
          ejercicios: ejercicios,
          nombreDe: nombreDe,
          consulta: 'pajaro',
        ),
      ),
      ['Pájaros'],
    );
  });

  test('una consulta de solo espacios muestra todos', () {
    expect(
      nombres(
        catalogoVisible(
          ejercicios: ejercicios,
          nombreDe: nombreDe,
          consulta: '   ',
        ),
      ),
      hasLength(ejercicios.length),
    );
  });

  test('filtra por grupo muscular y oculta los grupos vacíos', () {
    final secciones = catalogoVisible(
      ejercicios: ejercicios,
      nombreDe: nombreDe,
      grupo: GrupoMuscular.hombros,
    );
    expect(grupos(secciones), [GrupoMuscular.hombros]);
    expect(nombres(secciones), [
      'Elevaciones laterales',
      'Pájaros',
      'Press militar',
    ]);
  });

  test('combina búsqueda y filtro', () {
    expect(
      nombres(
        catalogoVisible(
          ejercicios: ejercicios,
          nombreDe: nombreDe,
          consulta: 'press',
          grupo: GrupoMuscular.pecho,
        ),
      ),
      ['Press de banca'],
    );
  });

  test('sin coincidencias devuelve una lista vacía', () {
    expect(
      catalogoVisible(
        ejercicios: ejercicios,
        nombreDe: nombreDe,
        consulta: 'press',
        grupo: GrupoMuscular.piernas,
      ),
      isEmpty,
    );
  });

  test('no muestra los ejercicios propios archivados', () {
    final conArchivado = [
      ...ejercicios,
      const Ejercicio.propio(
        id: 9,
        nombre: 'Archivado',
        grupo: GrupoMuscular.pecho,
        archivado: true,
      ),
    ];
    expect(
      nombres(catalogoVisible(ejercicios: conArchivado, nombreDe: nombreDe)),
      isNot(contains('Archivado')),
    );
  });

  test('el grupo de un predefinido es el de su tipo', () {
    const e = Ejercicio.predefinido(
      id: 1,
      tipo: EjercicioPredefinido.sentadilla,
    );
    expect(e.grupoMuscular, GrupoMuscular.piernas);
  });
}
