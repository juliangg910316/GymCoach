/// Reglas del catálogo de ejercicios: búsqueda, filtro, agrupación y orden
/// (RF-5, RF-7 a RF-10 de la spec 001).
library;

import 'models/ejercicio.dart';
import 'models/grupo_muscular.dart';
import 'texto.dart';

/// Un ejercicio del catálogo con el nombre que se muestra.
typedef EntradaCatalogo = ({Ejercicio ejercicio, String nombre});

/// Ejercicios visibles de un grupo muscular.
typedef SeccionCatalogo = ({
  GrupoMuscular grupo,
  List<EntradaCatalogo> entradas,
});

/// Compara dos nombres sin distinguir mayúsculas ni tildes; si son
/// equivalentes, desempata con el texto original para un orden estable.
int compararNombres(String a, String b) {
  final comparacion = normalizar(a).compareTo(normalizar(b));
  return comparacion != 0 ? comparacion : a.compareTo(b);
}

/// Devuelve las secciones visibles del catálogo.
///
/// - [nombreDe] da el nombre mostrado de cada ejercicio (en el idioma
///   activo para los predefinidos).
/// - [consulta] filtra por nombre (vacía o solo espacios: sin filtro).
/// - [grupo] filtra por grupo muscular (`null`: todos).
///
/// Las secciones siguen el orden de [GrupoMuscular]; los grupos sin
/// ejercicios visibles y los ejercicios archivados no aparecen.
List<SeccionCatalogo> catalogoVisible({
  required List<Ejercicio> ejercicios,
  required String Function(Ejercicio ejercicio) nombreDe,
  String consulta = '',
  GrupoMuscular? grupo,
}) {
  final q = normalizar(consulta);
  final entradas = <EntradaCatalogo>[
    for (final ejercicio in ejercicios)
      if (!ejercicio.estaArchivado &&
          (grupo == null || ejercicio.grupoMuscular == grupo))
        (ejercicio: ejercicio, nombre: nombreDe(ejercicio)),
  ].where((e) => q.isEmpty || normalizar(e.nombre).contains(q)).toList();

  return [
    for (final g in GrupoMuscular.values)
      if (entradas.where((e) => e.ejercicio.grupoMuscular == g).toList()
          case final lista when lista.isNotEmpty)
        (
          grupo: g,
          entradas: lista..sort((a, b) => compararNombres(a.nombre, b.nombre)),
        ),
  ];
}
