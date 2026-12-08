import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/fechas.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/entrenamiento.dart';
import 'package:gym_coach/domain/models/preferencias.dart';
import 'package:gym_coach/domain/models/rutina.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/domain/models/unidades.dart';
import 'package:gym_coach/domain/validaciones_entrenamiento.dart';
import 'package:gym_coach/ui/entrenamiento/view_model/entrenamiento_cubit.dart';
import 'package:gym_coach/ui/entrenamiento/view_model/entrenamiento_state.dart';

import '../../../fakes/fake_entrenamiento_repository.dart';
import '../../../fakes/fake_preferencias_repository.dart';
import '../../../fakes/fake_rutina_repository.dart';

void main() {
  // Jueves 22 de enero de 2026: semana 4 de una mensual que empezó el
  // lunes 29 de diciembre de 2025.
  DateTime ahora() => DateTime(2026, 1, 22, 18, 30);
  final jueves = DateTime(2026, 1, 22);
  final miercoles = DateTime(2026, 1, 21);

  const banca = Ejercicio.predefinido(
    id: 1,
    tipo: EjercicioPredefinido.pressBanca,
  );
  const sentadilla = Ejercicio.predefinido(
    id: 2,
    tipo: EjercicioPredefinido.sentadilla,
  );
  const pecho = DiaRutina(
    id: 7,
    semana: 4,
    diaSemana: DateTime.thursday,
    nombre: 'Pecho',
    ejercicios: [
      EjercicioPlanificado(
        ejercicio: banca,
        series: 4,
        repsObjetivo: 8,
        pesoObjetivoKg: 45.36,
      ),
    ],
  );
  final rutina = Rutina(
    id: 1,
    nombre: 'Fuerza',
    tipo: TipoRutina.mensual,
    fechaInicio: DateTime(2025, 12, 29),
    dias: const [pecho],
  );

  late FakeRutinaRepository rutinas;
  late FakeEntrenamientoRepository entrenamientos;
  late FakePreferenciasRepository preferencias;
  late EntrenamientoCubit cubit;

  void crear([Rutina? conRutina]) {
    rutinas = FakeRutinaRepository(conRutina);
    entrenamientos = FakeEntrenamientoRepository();
    preferencias = FakePreferenciasRepository();
    cubit = EntrenamientoCubit(
      entrenamientoRepository: entrenamientos,
      rutinaRepository: rutinas,
      preferenciasRepository: preferencias,
      ahora: ahora,
    );
  }

  tearDown(() => cubit.close());

  test('empieza cargando', () {
    crear();
    expect(cubit.state.status, EntrenamientoStatus.cargando);
  });

  test('hoy, con lo previsto: series precargadas sin guardar', () async {
    crear(rutina);
    preferencias.preferencias = const Preferencias(unidadPeso: UnidadPeso.lb);
    await cubit.cargar();
    final s = cubit.state;
    expect(s.status, EntrenamientoStatus.listo);
    expect(s.dia, jueves);
    expect(s.hoy, jueves);
    expect(s.esHoy, isTrue);
    expect(s.puedeAvanzar, isFalse);
    expect(s.previsto, pecho);
    expect(s.tipoRutina, TipoRutina.mensual);
    expect(s.guardado, isFalse);
    expect(s.entrenado, isFalse);
    expect(s.unidadPeso, UnidadPeso.lb);
    expect(s.ejercicios.single.series, hasLength(4));
    expect(s.ejercicios.single.series.first.pesoKg, 45.36);
    expect(entrenamientos.llamadasGuardar, isEmpty);
  });

  test('sin rutina: nada previsto y sin ejercicios', () async {
    crear();
    await cubit.cargar();
    expect(cubit.state.status, EntrenamientoStatus.listo);
    expect(cubit.state.previsto, isNull);
    expect(cubit.state.tipoRutina, isNull);
    expect(cubit.state.ejercicios, isEmpty);
  });

  test('día de descanso: rutina, pero nada previsto', () async {
    crear(rutina);
    await cubit.cargar();
    await cubit.irA(miercoles);
    expect(cubit.state.dia, miercoles);
    expect(cubit.state.tipoRutina, TipoRutina.mensual);
    expect(cubit.state.previsto, isNull);
    expect(cubit.state.ejercicios, isEmpty);
  });

  test(
    'con entrenamiento guardado muestra lo guardado, no la rutina',
    () async {
      crear(rutina);
      entrenamientos.guardados[aTextoIso(jueves)] = Entrenamiento(
        dia: jueves,
        ejercicios: const [
          EjercicioRealizado(
            ejercicio: sentadilla,
            series: [Serie(pesoKg: 100, reps: 5, hecha: true)],
          ),
        ],
      );
      await cubit.cargar();
      expect(cubit.state.guardado, isTrue);
      expect(cubit.state.entrenado, isTrue);
      expect(cubit.state.ejercicios.single.ejercicio, sentadilla);
      // La cabecera sigue mostrando el día de la rutina.
      expect(cubit.state.previsto?.nombre, 'Pecho');
    },
  );

  test('un entrenamiento guardado vacío no vuelve a lo previsto', () async {
    crear(rutina);
    entrenamientos.guardados[aTextoIso(jueves)] = Entrenamiento(dia: jueves);
    await cubit.cargar();
    expect(cubit.state.guardado, isTrue);
    expect(cubit.state.ejercicios, isEmpty);
  });

  test('irA va a días pasados y nunca después de hoy', () async {
    crear(rutina);
    await cubit.cargar();
    await cubit.irA(DateTime(2025, 12, 31, 20));
    expect(cubit.state.dia, DateTime(2025, 12, 31));
    expect(cubit.state.esHoy, isFalse);
    expect(cubit.state.puedeAvanzar, isTrue);
    // Antes del inicio de la rutina: nada previsto.
    expect(cubit.state.previsto, isNull);

    await cubit.irA(DateTime(2026, 1, 30));
    expect(cubit.state.dia, jueves);
    expect(cubit.state.puedeAvanzar, isFalse);
  });

  test('recargar conserva el día mostrado', () async {
    crear(rutina);
    await cubit.cargar();
    await cubit.irA(miercoles);
    await cubit.cargar();
    expect(cubit.state.dia, miercoles);
  });

  test('carga las últimas veces de los ejercicios del día', () async {
    crear(rutina);
    entrenamientos.guardados['2026-01-15'] = Entrenamiento(
      dia: DateTime(2026, 1, 15),
      ejercicios: const [
        EjercicioRealizado(
          ejercicio: banca,
          series: [Serie(pesoKg: 60, reps: 8, hecha: true)],
        ),
      ],
    );
    await cubit.cargar();
    expect(cubit.state.ultimasVeces[banca.id]?.dia, DateTime(2026, 1, 15));
  });

  test('si fallan las últimas veces, se registra igual (sin línea)', () async {
    crear(rutina);
    entrenamientos.fallarUltimasVeces = true;
    await cubit.cargar();
    expect(cubit.state.status, EntrenamientoStatus.listo);
    expect(cubit.state.ultimasVeces, isEmpty);
  });

  test('error al cargar el día, la rutina o las preferencias', () async {
    for (final fallo in [
      () => entrenamientos.fallarObtener = true,
      () => rutinas.fallarObtener = true,
      () => preferencias.fallarObtener = true,
    ]) {
      crear(rutina);
      fallo();
      await cubit.cargar();
      expect(cubit.state.status, EntrenamientoStatus.error);
      await cubit.close();
    }
    crear();
  });

  group('registrar series', () {
    Future<void> hoyConPrevisto({UnidadPeso unidad = UnidadPeso.kg}) async {
      crear(rutina);
      preferencias.preferencias = Preferencias(unidadPeso: unidad);
      await cubit.cargar();
    }

    List<Serie> series() => cubit.state.ejercicios.single.series;
    Entrenamiento? enBd() => entrenamientos.guardados[aTextoIso(jueves)];

    test('el primer cambio guarda todo lo previsto', () async {
      await hoyConPrevisto();
      await cubit.marcar(0, 0, hecha: true);
      expect(cubit.state.guardado, isTrue);
      expect(cubit.state.entrenado, isTrue);
      expect(series().first.hecha, isTrue);
      final guardado = enBd();
      expect(guardado?.ejercicios.single.series, hasLength(4));
      expect(guardado?.ejercicios.single.series.first.hecha, isTrue);
      expect(guardado?.ejercicios.single.series[1].pesoKg, 45.36);
    });

    test('desmarcar conserva peso y repeticiones', () async {
      await hoyConPrevisto();
      await cubit.marcar(0, 1, hecha: true);
      await cubit.marcar(0, 1, hecha: false);
      expect(series()[1], const Serie(pesoKg: 45.36, reps: 8));
      expect(cubit.state.entrenado, isFalse);
      expect(enBd()?.ejercicios.single.series[1].hecha, isFalse);
    });

    test('cambiar el peso en lb guarda en kg', () async {
      await hoyConPrevisto(unidad: UnidadPeso.lb);
      await cubit.cambiarValores(0, 0, peso: '110', reps: '8');
      expect(series().first.pesoKg, 49.9);
      expect(enBd()?.ejercicios.single.series.first.pesoKg, 49.9);
    });

    test('un peso vacío se guarda como 0', () async {
      await hoyConPrevisto();
      await cubit.cambiarValores(0, 2, peso: '', reps: '12');
      expect(series()[2], const Serie(pesoKg: 0, reps: 12));
    });

    test('valores no válidos no se guardan y bloquean marcar', () async {
      await hoyConPrevisto();
      await cubit.cambiarValores(0, 0, peso: '45,36', reps: '0');
      expect(cubit.state.errorEn(0, 0), const SerieConErrores(errorReps: true));
      expect(entrenamientos.llamadasGuardar, isEmpty);
      expect(series().first.reps, 8);

      await cubit.marcar(0, 0, hecha: true);
      expect(series().first.hecha, isFalse);
      expect(entrenamientos.llamadasGuardar, isEmpty);

      await cubit.cambiarValores(0, 0, peso: '45,36', reps: '9');
      expect(cubit.state.errorEn(0, 0), isNull);
      expect(series().first.reps, 9);
      expect(entrenamientos.llamadasGuardar, hasLength(1));
    });

    test('los mismos valores no vuelven a guardar', () async {
      await hoyConPrevisto();
      await cubit.cambiarValores(0, 0, peso: '45,36', reps: '8');
      expect(entrenamientos.llamadasGuardar, isEmpty);
    });

    test('añadir serie copia la última, hasta 10', () async {
      await hoyConPrevisto();
      await cubit.cambiarValores(0, 3, peso: '50', reps: '6');
      await cubit.marcar(0, 3, hecha: true);
      await cubit.anadirSerie(0);
      expect(series(), hasLength(5));
      expect(series().last, const Serie(pesoKg: 50, reps: 6));
      expect(enBd()?.ejercicios.single.series, hasLength(5));

      for (var i = 0; i < 10; i++) {
        await cubit.anadirSerie(0);
      }
      expect(series(), hasLength(10));
      expect(cubit.state.puedeAnadirSerie(0), isFalse);
    });

    test('se quita una serie sin hacer, pero no una hecha', () async {
      await hoyConPrevisto();
      await cubit.marcar(0, 0, hecha: true);
      await cubit.quitarSerie(0, 0);
      expect(series(), hasLength(4));
      await cubit.quitarSerie(0, 3);
      expect(series(), hasLength(3));
      expect(enBd()?.ejercicios.single.series, hasLength(3));
    });

    test('las claves de las series se conservan al quitar una', () async {
      await hoyConPrevisto();
      final claves = cubit.state.clavesSerie.single;
      await cubit.quitarSerie(0, 1);
      expect(cubit.state.clavesSerie.single, [claves[0], claves[2], claves[3]]);
    });

    test('los guardados van en orden: uno no empieza hasta que acaba el '
        'anterior', () async {
      await hoyConPrevisto();
      final primero = Completer<void>();
      entrenamientos.retrasoGuardar = primero.future;
      final a = cubit.cambiarValores(0, 0, peso: '50', reps: '8');
      final b = cubit.cambiarValores(0, 0, peso: '55', reps: '8');
      await Future<void>.delayed(Duration.zero);
      expect(entrenamientos.llamadasGuardar, hasLength(1));
      primero.complete();
      await Future.wait([a, b]);
      expect(entrenamientos.llamadasGuardar, hasLength(2));
      expect(enBd()?.ejercicios.single.series.first.pesoKg, 55);
    });

    test('si falla el guardado al marcar, la serie no queda hecha', () async {
      await hoyConPrevisto();
      entrenamientos.fallarGuardar = true;
      await cubit.marcar(0, 0, hecha: true);
      expect(series().first.hecha, isFalse);
      expect(cubit.state.falloGuardar, isTrue);
      expect(cubit.state.guardado, isFalse);
    });

    test('si falla el guardado al escribir, se conserva y se reintenta con '
        'el siguiente cambio', () async {
      await hoyConPrevisto();
      entrenamientos.fallarGuardar = true;
      await cubit.cambiarValores(0, 0, peso: '45,36', reps: '12');
      expect(series().first.reps, 12);
      expect(cubit.state.falloGuardar, isTrue);

      entrenamientos.fallarGuardar = false;
      await cubit.marcar(0, 1, hecha: true);
      expect(cubit.state.falloGuardar, isFalse);
      expect(enBd()?.ejercicios.single.series.first.reps, 12);
    });

    test(
      'un guardado que termina tras cambiar de día no toca el día nuevo',
      () async {
        await hoyConPrevisto();
        final lento = Completer<void>();
        entrenamientos.retrasoGuardar = lento.future;
        final marcado = cubit.marcar(0, 0, hecha: true);
        await cubit.irA(miercoles);
        lento.complete();
        await marcado;
        expect(cubit.state.dia, miercoles);
        expect(cubit.state.ejercicios, isEmpty);
        expect(enBd()?.ejercicios.single.series.first.hecha, isTrue);
      },
    );
  });

  group('añadir y quitar ejercicios', () {
    Entrenamiento? enBd() => entrenamientos.guardados[aTextoIso(jueves)];

    test('añadir: al final, 3 series de 10 sin peso, y se guarda', () async {
      crear(rutina);
      await cubit.cargar();
      await cubit.anadirEjercicio(sentadilla);
      final ultimo = cubit.state.ejercicios.last;
      expect(ultimo.ejercicio, sentadilla);
      expect(ultimo.series, List.filled(3, const Serie(reps: 10)));
      expect(cubit.state.clavesSerie.last, hasLength(3));
      expect(cubit.state.guardado, isTrue);
      expect(enBd()?.ejercicios, hasLength(2));
    });

    test('añadir en un día de descanso o sin rutina', () async {
      crear();
      await cubit.cargar();
      await cubit.anadirEjercicio(banca);
      expect(cubit.state.ejercicios.single.ejercicio, banca);
      expect(enBd()?.ejercicios.single.series, hasLength(3));
    });

    test('el mismo ejercicio dos veces y como mucho 20', () async {
      crear();
      await cubit.cargar();
      for (var i = 0; i < 22; i++) {
        await cubit.anadirEjercicio(banca);
      }
      expect(cubit.state.ejercicios, hasLength(20));
      expect(cubit.state.puedeAnadirEjercicio, isFalse);
      expect(cubit.state.clavesEjercicio.toSet(), hasLength(20));
    });

    test('añadir pide la última vez del ejercicio', () async {
      crear(rutina);
      entrenamientos.guardados['2026-01-12'] = Entrenamiento(
        dia: DateTime(2026, 1, 12),
        ejercicios: const [
          EjercicioRealizado(
            ejercicio: sentadilla,
            series: [Serie(pesoKg: 100, reps: 5, hecha: true)],
          ),
        ],
      );
      await cubit.cargar();
      expect(cubit.state.ultimasVeces.containsKey(sentadilla.id), isFalse);
      await cubit.anadirEjercicio(sentadilla);
      expect(
        cubit.state.ultimasVeces[sentadilla.id]?.dia,
        DateTime(2026, 1, 12),
      );
    });

    test('quitar el último deja el día guardado y vacío', () async {
      crear(rutina);
      await cubit.cargar();
      await cubit.marcar(0, 0, hecha: true);
      await cubit.quitarEjercicio(0);
      expect(cubit.state.ejercicios, isEmpty);
      expect(cubit.state.clavesEjercicio, isEmpty);
      expect(enBd(), Entrenamiento(dia: jueves));
      // Al recargar no vuelve lo previsto.
      await cubit.cargar();
      expect(cubit.state.ejercicios, isEmpty);
      expect(cubit.state.guardado, isTrue);
    });
  });

  group('récords (spec 007)', () {
    // 15 ene: 50 kg × 8 hecha. Hoy: 4 series previstas de 45,36 kg × 8.
    void historial() => entrenamientos.guardados['2026-01-15'] = Entrenamiento(
      dia: DateTime(2026, 1, 15),
      ejercicios: const [
        EjercicioRealizado(
          ejercicio: banca,
          series: [Serie(pesoKg: 50, reps: 8, hecha: true)],
        ),
      ],
    );

    test('carga las sesiones de los ejercicios del día', () async {
      crear(rutina);
      historial();
      await cubit.cargar();
      expect(cubit.state.conRecords, isTrue);
      expect(cubit.state.historialRecords[banca.id], hasLength(1));
      expect(cubit.state.seriesConRecord, isEmpty);
    });

    test('marcar, superar y desmarcar mueven el distintivo', () async {
      crear(rutina);
      historial();
      await cubit.cargar();
      await cubit.marcar(0, 0, hecha: true);
      // 45,36 × 8 no supera a 50 × 8.
      expect(cubit.state.seriesConRecord, isEmpty);

      await cubit.cambiarValores(0, 1, peso: '60', reps: '8');
      await cubit.marcar(0, 1, hecha: true);
      expect(cubit.state.seriesConRecord, {(ejercicio: 0, serie: 1)});

      await cubit.cambiarValores(0, 2, peso: '60', reps: '10');
      await cubit.marcar(0, 2, hecha: true);
      expect(cubit.state.seriesConRecord, {(ejercicio: 0, serie: 2)});

      await cubit.marcar(0, 2, hecha: false);
      expect(cubit.state.seriesConRecord, {(ejercicio: 0, serie: 1)});
    });

    test(
      'si fallan las sesiones, sin distintivos y se sigue marcando',
      () async {
        crear(rutina);
        entrenamientos.fallarSesiones = true;
        await cubit.cargar();
        expect(cubit.state.status, EntrenamientoStatus.listo);
        expect(cubit.state.conRecords, isFalse);
        await cubit.marcar(0, 0, hecha: true);
        expect(cubit.state.ejercicios.single.series.first.hecha, isTrue);
        expect(cubit.state.seriesConRecord, isEmpty);
      },
    );

    test('añadir un ejercicio pide sus sesiones', () async {
      crear(rutina);
      entrenamientos.guardados['2026-01-12'] = Entrenamiento(
        dia: DateTime(2026, 1, 12),
        ejercicios: const [
          EjercicioRealizado(
            ejercicio: sentadilla,
            series: [Serie(pesoKg: 100, reps: 5, hecha: true)],
          ),
        ],
      );
      await cubit.cargar();
      expect(cubit.state.historialRecords.containsKey(sentadilla.id), isFalse);
      await cubit.anadirEjercicio(sentadilla);
      expect(cubit.state.historialRecords[sentadilla.id], hasLength(1));
    });
  });
}
