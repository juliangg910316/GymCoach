/// Validaciones del formulario de ejercicio propio (RF-16 a RF-19).
library;

import 'package:characters/characters.dart';

import 'models/grupo_muscular.dart';
import 'texto.dart';

/// Longitud máxima del nombre, en caracteres visibles.
const longitudMaximaNombre = 40;

/// Error de validación del nombre de un ejercicio.
enum ErrorNombre { vacio, demasiadoLargo, repetido }

/// Valida el nombre de un ejercicio propio.
///
/// [nombresOcupados] son los nombres con los que no puede coincidir: los
/// propios no archivados (sin el que se está editando) y los predefinidos
/// en el idioma activo. Devuelve `null` si el nombre es válido.
ErrorNombre? validarNombreEjercicio(
  String nombre, {
  required Iterable<String> nombresOcupados,
}) {
  final limpio = nombre.trim();
  if (limpio.isEmpty) return ErrorNombre.vacio;
  if (limpio.characters.length > longitudMaximaNombre) {
    return ErrorNombre.demasiadoLargo;
  }
  if (nombresOcupados.any((ocupado) => sonEquivalentes(ocupado, limpio))) {
    return ErrorNombre.repetido;
  }
  return null;
}

/// `true` si se ha elegido un grupo muscular.
bool validarGrupo(GrupoMuscular? grupo) => grupo != null;
