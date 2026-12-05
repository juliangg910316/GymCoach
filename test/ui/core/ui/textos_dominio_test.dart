import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/ejercicio.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
import 'package:gym_coach/domain/models/tipo_rutina.dart';
import 'package:gym_coach/domain/texto.dart';
import 'package:gym_coach/l10n/app_localizations.dart';
import 'package:gym_coach/ui/core/ui/textos_dominio.dart';

void main() {
  for (final idioma in ['es', 'pt', 'en']) {
    group(idioma, () {
      final l10n = lookupAppLocalizations(Locale(idioma));

      test('los 35 predefinidos tienen nombre y no hay dos equivalentes', () {
        final nombres = nombresPredefinidos(l10n);
        expect(nombres.keys.toSet(), EjercicioPredefinido.values.toSet());
        for (final nombre in nombres.values) {
          expect(nombre.trim(), isNotEmpty);
        }
        final normalizados = nombres.values.map(normalizar).toSet();
        expect(normalizados, hasLength(35));
      });

      test('los 8 grupos tienen nombre', () {
        final nombres = GrupoMuscular.values
            .map((g) => nombreGrupo(l10n, g))
            .toSet();
        expect(nombres, hasLength(8));
        expect(nombres.every((n) => n.trim().isNotEmpty), isTrue);
      });

      test('los 7 días de la semana y los 2 tipos de rutina tienen nombre', () {
        final dias = [for (var d = 1; d <= 7; d++) nombreDiaSemana(l10n, d)];
        expect(dias.toSet(), hasLength(7));
        expect(dias.every((n) => n.trim().isNotEmpty), isTrue);
        final tipos = TipoRutina.values.map((t) => nombreTipoRutina(l10n, t));
        expect(tipos.toSet(), hasLength(2));
      });
    });
  }

  test('los nombres coinciden con el anexo de la spec', () {
    final es = lookupAppLocalizations(const Locale('es'));
    final pt = lookupAppLocalizations(const Locale('pt'));
    final en = lookupAppLocalizations(const Locale('en'));

    expect(
      nombrePredefinido(es, EjercicioPredefinido.pressBanca),
      'Press de banca',
    );
    expect(
      nombrePredefinido(pt, EjercicioPredefinido.pressBanca),
      'Supino reto',
    );
    expect(
      nombrePredefinido(en, EjercicioPredefinido.pressBanca),
      'Bench press',
    );
    expect(nombrePredefinido(es, EjercicioPredefinido.pajaros), 'Pájaros');
    expect(
      nombrePredefinido(en, EjercicioPredefinido.ruedaAbdominal),
      'Ab wheel rollout',
    );
    expect(nombreGrupo(pt, GrupoMuscular.abdomen), 'Abdômen');
    expect(nombreGrupo(en, GrupoMuscular.gluteos), 'Glutes');
  });

  test('días y tipos coinciden con la spec', () {
    final es = lookupAppLocalizations(const Locale('es'));
    final pt = lookupAppLocalizations(const Locale('pt'));
    final en = lookupAppLocalizations(const Locale('en'));
    expect(nombreDiaSemana(es, 1), 'Lunes');
    expect(nombreDiaSemana(pt, 1), 'Segunda-feira');
    expect(nombreDiaSemana(en, 7), 'Sunday');
    expect(nombreTipoRutina(es, TipoRutina.mensual), 'Mensual (4 semanas)');
    expect(nombreTipoRutina(en, TipoRutina.semanal), 'Weekly');
  });

  test('nombreEjercicio: predefinido traducido y propio tal cual', () {
    final pt = lookupAppLocalizations(const Locale('pt'));
    expect(
      nombreEjercicio(
        pt,
        const Ejercicio.predefinido(
          id: 1,
          tipo: EjercicioPredefinido.pressBanca,
        ),
      ),
      'Supino reto',
    );
    expect(
      nombreEjercicio(
        pt,
        const Ejercicio.propio(
          id: 2,
          nombre: 'Remo T',
          grupo: GrupoMuscular.espalda,
        ),
      ),
      'Remo T',
    );
  });
}
