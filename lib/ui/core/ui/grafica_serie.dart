/// Gráfica de línea de una serie en el tiempo (peso corporal, spec 005;
/// medidas, spec 006), con `fl_chart` (dependencia aprobada por el autor).
library;

import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../domain/fechas.dart';
import '../../../utils/formatters.dart';

/// Un punto por día: el eje X son los días reales desde el primero
/// (huecos proporcionales al tiempo) y el eje Y, el valor ya en la unidad
/// mostrada. [objetivo], si hay, es una línea horizontal discontinua.
/// [formatear] pone el valor con su unidad en el tooltip y en la línea del
/// objetivo. Necesita al menos 2 puntos.
class GraficaSerie extends StatelessWidget {
  const GraficaSerie({
    required this.puntos,
    required this.formatear,
    this.objetivo,
    super.key,
  });

  /// Los puntos, del más antiguo al más reciente.
  final List<({DateTime dia, double valor})> puntos;

  final String Function(double valor) formatear;

  final double? objetivo;

  @override
  Widget build(BuildContext context) {
    final idioma = Localizations.localeOf(context).languageCode;
    final colores = Theme.of(context).colorScheme;
    final estilo = Theme.of(context).textTheme.labelSmall;
    final primero = puntos.first.dia;
    final spots = [
      for (final p in puntos)
        FlSpot(diasEntre(primero, p.dia).toDouble(), p.valor),
    ];
    final objetivo = this.objetivo;
    final valores = [for (final p in spots) p.y, ?objetivo];
    final minY = (valores.reduce(math.min) - 1).floorToDouble();
    final maxY = (valores.reduce(math.max) + 1).ceilToDouble();
    final maxX = math.max(spots.last.x, 1).toDouble();

    String fecha(double x) =>
        formatearFechaCorta(sumarDias(primero, x.round()), idioma);

    return SizedBox(
      height: 220,
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: maxX,
          minY: minY,
          maxY: maxY,
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              color: colores.primary,
              barWidth: 3,
              dotData: const FlDotData(),
            ),
          ],
          extraLinesData: ExtraLinesData(
            horizontalLines: [
              if (objetivo != null)
                HorizontalLine(
                  y: objetivo,
                  color: colores.tertiary,
                  dashArray: [6, 4],
                  label: HorizontalLineLabel(
                    show: true,
                    alignment: Alignment.topRight,
                    style: estilo?.copyWith(color: colores.tertiary),
                    labelResolver: (_) => formatear(objetivo),
                  ),
                ),
            ],
          ),
          lineTouchData: LineTouchData(
            touchTooltipData: LineTouchTooltipData(
              getTooltipColor: (_) => colores.inverseSurface,
              getTooltipItems: (tocados) => [
                for (final t in tocados)
                  LineTooltipItem(
                    '${fecha(t.x)}\n${formatear(t.y)}',
                    TextStyle(color: colores.onInverseSurface),
                  ),
              ],
            ),
          ),
          gridData: const FlGridData(drawVerticalLine: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                getTitlesWidget: (valor, meta) => SideTitleWidget(
                  meta: meta,
                  child: Text(meta.formattedValue, style: estilo),
                ),
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                interval: math.max(1, (maxX / 3).ceilToDouble()),
                getTitlesWidget: (valor, meta) => SideTitleWidget(
                  meta: meta,
                  child: Text(fecha(valor), style: estilo),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
