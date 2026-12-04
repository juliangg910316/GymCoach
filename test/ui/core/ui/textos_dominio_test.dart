import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_coach/domain/models/ejercicio_predefinido.dart';
import 'package:gym_coach/domain/models/grupo_muscular.dart';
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
}
