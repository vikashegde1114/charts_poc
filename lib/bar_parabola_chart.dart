import 'package:flutter/material.dart';
import 'package:highcharts_flutter/highcharts.dart';

class BarParabolaChart extends StatelessWidget {
  const BarParabolaChart({
    super.key,
    this.callData = _defaultCallData,
    this.putData = _defaultPutData,
    this.plotLineValueA = 39,
    this.plotLineValueB = 47,
    this.plotLineTextA = 'Nifty(23100)',
    this.plotLineTextB = 'ATM(29500)',
    this.categories = const [
      "09:50",
      "09:60",
      "10:00",
      "10:10",
      "10:20",
      "10:30",
      "10:40",
      "10:50",
      "11:00",
      "11:10",
      "11:20",
      "11:30",
      "11:40",
      "11:50",
      "12:00",
      "12:10",
      "12:20",
      "12:30",
      "12:40",
      "12:50",
    ],
  });

  final List<List<num?>> callData;
  final List<List<num?>> putData;
  final num plotLineValueA;
  final num plotLineValueB;
  final String plotLineTextA;
  final String plotLineTextB;
  final List<String> categories;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: HighchartsChart(
        HighchartsOptions(
          //credits: HighchartsCreditsOptions(enabled: false),
          chart: HighchartsChartOptions(type: 'column'),
          title: HighchartsTitleOptions(text: ''),
          xAxis: [
            HighchartsXAxisOptions(
              title: HighchartsXAxisTitleOptions(
                offset: -6,
                text:
                    '<span style="background:#F4F4F4;padding:2px 6px;border-radius:4px;">Time</span>',
                useHTML: true,
                align: 'high',
              ),
              offset: 15,
              categories: null,

              gridLineWidth: 1,
              lineWidth: 0,
              plotLines: [
                HighchartsXAxisPlotLinesOptions(
                  value: plotLineValueA,
                  color: '#007A27',
                  width: 2,
                  dashStyle: 'dot',
                  label: HighchartsXAxisPlotLinesLabelOptions(
                    style: {"backgroundColor": "#F7F7F7", "padding": "2px"},
                    useHTML: true,
                    text: plotLineTextA,
                    align: 'center',
                    verticalAlign: 'top',
                    y: 30,
                    x: -45,
                    rotation: 0,
                    textAlign: 'center',
                  ),
                ),
                HighchartsXAxisPlotLinesOptions(
                  value: plotLineValueB,
                  color: '#808080',
                  width: 2,
                  dashStyle: 'dot',
                  label: HighchartsXAxisPlotLinesLabelOptions(
                    style: {"backgroundColor": "#F7F7F7", "padding": "2px"},
                    text: plotLineTextB,
                    align: 'center',
                    verticalAlign: 'top',
                    y: 0,
                    x: -45,
                    useHTML: true,
                    rotation: 0,
                    textAlign: 'center',
                  ),
                ),
              ],
            ),
          ],
          yAxis: [
            HighchartsYAxisOptions(
              min: 0,
              title: HighchartsYAxisTitleOptions(
                offset: -6,
                text:
                    '<span style="background:#F4F4F4;padding:2px 6px;border-radius:4px;">Call / Put Value</span>',
                useHTML: true,
                align: 'high',
              ),
              gridLineWidth: 1,
              offset: 10,
            ),
          ],
          tooltip: HighchartsTooltipOptions(valueSuffix: ''),
          plotOptions: HighchartsPlotOptions(
            column: HighchartsColumnSeriesOptions(
              groupPadding: 0.1,
              borderWidth: 0,
            ),
          ),
          legend: HighchartsLegendOptions(
            reversed: false,
            layout: 'horizontal',
            align: 'left',
            verticalAlign: 'top',
            x: 50,
            y: 0,
            floating: true,
            backgroundColor: '#FFFFFF',
          ),
          series: [
            // Left half including center (green)
            HighchartsColumnSeries(
              options: HighchartsColumnSeriesOptions(color: "#007A27"),
              name: 'Call',
              data: callData,
            ),
            // Right half after center (red)
            HighchartsColumnSeries(
              options: HighchartsColumnSeriesOptions(color: "#B22602"),
              name: 'Put',
              data: putData,
            ),
          ],
        ),
        javaScriptModules: const ['https://code.highcharts.com/highcharts.js'],
        javaScript: _customizeChart(),
      ),
    );
  }

  // Defaults preserve current visual output when no data is passed
  static const List<List<num?>> _defaultCallData = [
    [0, 26000],
    [1, 25000],
    [2, 24021],
    [3, 23062],
    [4, 22123],
    [5, 21205],
    [6, 20307],
    [7, 19429],
    [8, 18572],
    [9, 17736],
    [10, 16919],
    [11, 16123],
    [12, 15348],
    [13, 14593],
    [14, 13858],
    [15, 13144],
    [16, 12450],
    [17, 11777],
    [18, 11124],
    [19, 10491],
    [20, 9879],
    [21, 9287],
    [22, 8716],
    [23, 8165],
    [24, 7635],
    [25, 7124],
    [26, 6635],
    [27, 6165],
    [28, 5716],
    [29, 5288],
    [30, 4880],
    [31, 4492],
    [32, 4125],
    [33, 3778],
    [34, 3451],
    [35, 3145],
    [36, 2860],
    [37, 2594],
    [38, 2349],
    [39, 2125],
    [40, 1921],
    [41, 1737],
    [42, 1574],
    [43, 1431],
    [44, 1309],
    [45, 1207],
    [46, 1125],
    [47, 1064],
    [48, 1023],
    [49, 1003],
    [50, 1003],
    [51, null],
    [52, null],
    [53, null],
    [54, null],
    [55, null],
    [56, null],
    [57, null],
    [58, null],
    [59, null],
    [60, null],
    [61, null],
    [62, null],
    [63, null],
    [64, null],
    [65, null],
    [66, null],
    [67, null],
    [68, null],
    [69, null],
    [70, null],
    [71, null],
    [72, null],
    [73, null],
    [74, null],
    [75, null],
    [76, null],
    [77, null],
    [78, null],
    [79, null],
    [80, null],
    [81, null],
    [82, null],
    [83, null],
    [84, null],
    [85, null],
    [86, null],
    [87, null],
    [88, null],
    [89, null],
    [90, null],
    [91, null],
    [92, null],
    [93, null],
    [94, null],
    [95, null],
    [96, null],
    [97, null],
    [98, null],
    [99, null],
  ];

  static const List<List<num?>> _defaultPutData = [
    [0, null],
    [1, null],
    [2, null],
    [3, null],
    [4, null],
    [5, null],
    [6, null],
    [7, null],
    [8, null],
    [9, null],
    [10, null],
    [11, null],
    [12, null],
    [13, null],
    [14, null],
    [15, null],
    [16, null],
    [17, null],
    [18, null],
    [19, null],
    [20, null],
    [21, null],
    [22, null],
    [23, null],
    [24, null],
    [25, null],
    [26, null],
    [27, null],
    [28, null],
    [29, null],
    [30, null],
    [31, null],
    [32, null],
    [33, null],
    [34, null],
    [35, null],
    [36, null],
    [37, null],
    [38, null],
    [39, null],
    [40, null],
    [41, null],
    [42, null],
    [43, null],
    [44, null],
    [45, null],
    [46, null],
    [47, null],
    [48, null],
    [49, null],
    [50, null],
    [51, 1023],
    [52, 1064],
    [53, 1125],
    [54, 1207],
    [55, 1309],
    [56, 1431],
    [57, 1574],
    [58, 1737],
    [59, 1921],
    [60, 2125],
    [61, 2349],
    [62, 2594],
    [63, 2860],
    [64, 3145],
    [65, 3451],
    [66, 3778],
    [67, 4125],
    [68, 4492],
    [69, 4880],
    [70, 5288],
    [71, 5716],
    [72, 6165],
    [73, 6635],
    [74, 7124],
    [75, 7635],
    [76, 8165],
    [77, 8716],
    [78, 9287],
    [79, 9879],
    [80, 10491],
    [81, 11124],
    [82, 11777],
    [83, 12450],
    [84, 13144],
    [85, 13858],
    [86, 14593],
    [87, 15348],
    [88, 16123],
    [89, 16919],
    [90, 17736],
    [91, 18572],
    [92, 19429],
    [93, 20307],
    [94, 21205],
    [95, 22123],
    [96, 23062],
    [97, 24021],
    [98, 25000],
    [99, 26000],
  ];

  String _customizeChart() {
    final String labelsJsArray = _labelsArrayJS();
    return '''
      Highcharts.addEvent(Highcharts.Series, 'afterRender', function () {
        if (this.type !== 'column') return;

        const series = this;
        const totalPoints = series.points.length;
        const yValues = series.points.map(p => p.y || 0);
        const maxY = Math.max.apply(null, yValues);
        const minY = Math.min.apply(null, yValues);
        const maxTriangleHeight = 10;

        series.points.forEach(function (point, i) {
          if (!point.graphic) return;
          const shape = point.shapeArgs;
          if (!shape) return;

          const x = shape.x;
          const y = shape.y;
          const width = shape.width;
          const height = shape.height;

          const centerIndex = Math.floor(totalPoints / 2);

          const value = point.y || 0;
          const range = Math.max(1e-6, (maxY - minY));
          const norm = Math.max(0, Math.min(1, (value - minY) / range));
          const triangleHeight = maxTriangleHeight * norm;

          if (i == centerIndex) {
            return;
          }

          let path;
          if (i < centerIndex) {
            path = [
              'M', x, y + height,
              'L', x, y + triangleHeight,
              'L', x, y,
              'L', x + width, y + triangleHeight,
              'L', x + width, y + height,
              'Z'
            ];
          } else {
            path = [
              'M', x, y + height,
              'L', x, y + triangleHeight,
              'L', x + width, y,
              'L', x + width, y + triangleHeight,
              'L', x + width, y + height,
              'Z'
            ];
          }

          point.graphic.attr({ d: path });
        });
      });

      // Configure X-axis ticks and labels based on provided categories
      Highcharts.addEvent(Highcharts.Chart, 'load', function () {
        try {
          var labels = $labelsJsArray; // injected from Dart
          if (!labels || labels.length < 2) {
            return; // need at least 2 labels to compute ticks
          }
          var axis = this.xAxis && this.xAxis[0];
          if (!axis) return;

          var dataMin = Math.round(axis.dataMin || 0);
          var dataMax = Math.round(axis.dataMax || 0);
          if (!(isFinite(dataMin) && isFinite(dataMax)) || dataMax <= dataMin) {
            return;
          }

          var count = labels.length;
          var step = (dataMax - dataMin) / (count - 1);
          var ticks = [];
          for (var i = 0; i < count; i++) {
            ticks.push(Math.round(dataMin + i * step));
          }

          axis.update({
            tickPositions: ticks,
            labels: {
              formatter: function () {
                var idx = ticks.indexOf(this.value);
                return (idx >= 0 && idx < labels.length) ? labels[idx] : this.value;
              }
            }
          }, false);

          this.redraw(false);
        } catch (e) {
          // swallow errors to avoid breaking chart
        }
      });
    ''';
  }

  String _labelsArrayJS() {
    if (categories.isEmpty) return '[]';
    final String escaped = categories
        .map((s) => s.replaceAll('\\\\', '\\\\').replaceAll("'", r"\'"))
        .map((s) => "'$s'")
        .join(', ');
    return '[$escaped]';
  }
}
