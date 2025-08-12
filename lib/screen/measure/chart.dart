import 'package:flutter/material.dart';
import 'package:community_charts_flutter/community_charts_flutter.dart' as charts;
import 'heartrate.dart';

class BPMChart extends StatelessWidget {
  final List<charts.Series<SensorValue, DateTime>> _data;

  BPMChart(List<SensorValue> data, {List<SensorValue>? data2})
      : _data = data2 == null
      ? [_updateChartData(data, 1)] // الخط الأول (أحمر)
      : [_updateChartData(data, 1), _updateChartData(data2, 2)]; // الخط الثاني (أسود)

  static charts.Series<SensorValue, DateTime> _updateChartData(List<SensorValue> data, int seriesNumber) {
    return charts.Series<SensorValue, DateTime>(
      id: seriesNumber == 1 ? "Red Line" : "Black Line",
      colorFn: (_, __) => seriesNumber == 1
          ? charts.MaterialPalette.red.shadeDefault // ✅ الخط الأول باللون الأحمر
          : charts.MaterialPalette.black, // ✅ الخط الثاني باللون الأسود
      domainFn: (datum, index) => datum.time,
      measureFn: (datum, index) => datum.value,
      data: data,
    );
  }

  @override
  Widget build(BuildContext context) {
    return charts.TimeSeriesChart(
      _data,
      animate: true,
      defaultRenderer: charts.LineRendererConfig(
        includePoints: false,
        strokeWidthPx: 2.5, // ✅ خط أكثر وضوحًا
      ),
      primaryMeasureAxis: charts.NumericAxisSpec(
        showAxisLine: true,
        renderSpec: charts.GridlineRendererSpec(
          lineStyle: charts.LineStyleSpec(
            thickness: 1,
            color: charts.MaterialPalette.gray.shadeDefault,
          ),
        ),
      ),
      domainAxis: charts.DateTimeAxisSpec(
        showAxisLine: true,
        renderSpec: charts.GridlineRendererSpec(
          lineStyle: charts.LineStyleSpec(
            thickness: 1,
            color: charts.MaterialPalette.gray.shadeDefault,
          ),
        ),
      ),
      dateTimeFactory: const charts.LocalDateTimeFactory(),
    );
  }
}
