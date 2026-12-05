/// Reglas del ciclo de la rutina: semana del ciclo y fecha de inicio
/// (RF-4 a RF-8 y RF-12 de la spec 002).
///
/// Todas las funciones reciben "hoy" como parámetro.
library;

import 'fechas.dart';
import 'models/tipo_rutina.dart';

/// `true` si la rutina que empieza en [inicio] ya ha empezado en [hoy].
bool haEmpezado({required DateTime inicio, required DateTime hoy}) =>
    diasEntre(inicio, hoy) >= 0;

/// Semana del ciclo (1 a `tipo.semanas`) en [hoy], o `null` si la rutina
/// aún no ha empezado.
int? semanaDelCiclo({
  required DateTime inicio,
  required TipoRutina tipo,
  required DateTime hoy,
}) {
  final dias = diasEntre(inicio, hoy);
  if (dias < 0) return null;
  return (dias ~/ 7) % tipo.semanas + 1;
}

/// Semana que muestra el selector al abrir la rutina: la de hoy, o la 1
/// si la rutina aún no ha empezado.
int semanaInicialDelSelector({
  required DateTime inicio,
  required TipoRutina tipo,
  required DateTime hoy,
}) => semanaDelCiclo(inicio: inicio, tipo: tipo, hoy: hoy) ?? 1;

/// Fecha de inicio propuesta al crear una rutina: el lunes de esta semana.
DateTime fechaInicioPorDefecto(DateTime hoy) => lunesDe(hoy);

/// Lunes más tardío que se puede elegir como inicio: el de la semana
/// siguiente a [hoy].
DateTime ultimoLunesPermitido(DateTime hoy) => sumarDias(lunesDe(hoy), 7);

/// `true` si [fecha] es un lunes no posterior a [ultimoLunesPermitido].
bool esFechaInicioValida(DateTime fecha, {required DateTime hoy}) =>
    fecha.weekday == DateTime.monday &&
    diasEntre(fecha, ultimoLunesPermitido(hoy)) >= 0;
