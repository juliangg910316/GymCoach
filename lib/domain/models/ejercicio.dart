/// Modelo de dominio de un ejercicio del catálogo.
///
/// Un ejercicio es predefinido (viene con la app y se traduce con su clave)
/// o propio (lo crea el usuario y se muestra con el nombre que escribió).
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import 'ejercicio_predefinido.dart';
import 'grupo_muscular.dart';

part 'ejercicio.freezed.dart';

/// Ejercicio del catálogo: [Predefinido] o [Propio].
@freezed
sealed class Ejercicio with _$Ejercicio {
  const Ejercicio._();

  /// Ejercicio que trae la app. No se edita ni se borra.
  const factory Ejercicio.predefinido({
    required int id,
    required EjercicioPredefinido tipo,
  }) = Predefinido;

  /// Ejercicio creado por el usuario.
  const factory Ejercicio.propio({
    required int id,
    required String nombre,
    required GrupoMuscular grupo,
    @Default(false) bool archivado,
  }) = Propio;

  /// Grupo muscular del ejercicio.
  GrupoMuscular get grupoMuscular => switch (this) {
    Predefinido(:final tipo) => tipo.grupo,
    Propio(:final grupo) => grupo,
  };

  /// `true` si es un ejercicio propio archivado (no se muestra en el
  /// catálogo).
  bool get estaArchivado => switch (this) {
    Predefinido() => false,
    Propio(:final archivado) => archivado,
  };
}
