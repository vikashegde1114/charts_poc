import 'package:flutter/material.dart';
import 'package:highcharts_flutter/highcharts.dart';

class BarPatternChart extends StatelessWidget {
  // Visual constants
  static const int _chartHeight = 500;
  static const String _chartBackgroundColor = '#ffffff';
  static const String _callColor = '#007A27';
  static const String _putColor = '#B22602';
  static const double _xOffset = 0.2;
  static const double _pointWidth = 25.0;

  final String title;
  final List<String> categories;
  final List<num>
  callBaseData; // Full height bars (with pattern when specified)
  final List<num> callOverlayData; // Overlay bars (solid color, smaller height)
  final List<num> putBaseData; // Full height bars (with pattern when specified)
  final List<num> putOverlayData; // Overlay bars (solid color, smaller height)
  final List<bool> callHasPattern; // true for diagonal pattern on base
  final List<bool> putHasPattern; // true for diagonal pattern on base
  final List<bool>
  callHasOutline; // true for white fill + colored border on base
  final List<bool>
  putHasOutline; // true for white fill + colored border on base

  const BarPatternChart({
    super.key,
    required this.title,
    required this.categories,
    required this.callBaseData,
    required this.callOverlayData,
    required this.putBaseData,
    required this.putOverlayData,
    this.callHasPattern = const [],
    this.putHasPattern = const [],
    this.callHasOutline = const [],
    this.putHasOutline = const [],
  });

  // Maps y values into [x, y] pairs with a fractional offset for side-by-side bars
  List<List<Object>> _xyWithOffset(List<num> values, double offset) {
    return List.generate(values.length, (i) => [i + offset, values[i]]);
  }

  String _customizeChart() {
    return '''
        // Global formatter for y values: Cr, L, K, else raw
        if (typeof window !== 'undefined') {
          if (!window._tickFormatter) {
            window._tickFormatter = function(value) {
              if (value >= 10000000) {
                return (value / 10000000).toFixed(2) + ' Cr';
              } else if (value >= 100000) {
                return (value / 100000).toFixed(0) + ' L';
              } else if (value >= 1000) {
                return (value / 1000).toFixed(0) + ' K';
              } else {
                return value.toString();
              }
            };
          }
        } else if (typeof _tickFormatter === 'undefined') {
          var _tickFormatter = function(value) {
            if (value >= 10000000) {
              return (value / 10000000).toFixed(2) + ' Cr';
            } else if (value >= 100000) {
              return (value / 100000).toFixed(0) + ' L';
            } else if (value >= 1000) {
              return (value / 1000).toFixed(0) + ' K';
            } else {
              return value.toString();
            }
          };
        }

        Highcharts.addEvent(Highcharts.Chart, 'load', function() {
          const diagonalPattern = 'M 0 10 L 10 0 M 10 10 L 20 0 M -10 10 L 0 0';
          const chart = this;
          
          // Disable inactive state (gray out effect) on hover
          chart.update({
            plotOptions: {
              column: {
                states: {
                  inactive: {
                    opacity: 1.0
                  }
                }
              }
            }
          }, false);
          
          // Apply patterns to specific base bars only
          const callHasPattern = ${callHasPattern.isNotEmpty ? callHasPattern.toString() : 'false'};
          const putHasPattern = ${putHasPattern.isNotEmpty ? putHasPattern.toString() : 'false'};
          const callHasOutline = ${callHasOutline.isNotEmpty ? callHasOutline.toString() : 'false'};
          const putHasOutline = ${putHasOutline.isNotEmpty ? putHasOutline.toString() : 'false'};
          
          // Apply outline/pattern to call base bars (series 0). Outline takes precedence.
          chart.series[0].data.forEach(function(point, index) {
            const hasOutline = Array.isArray(callHasOutline) && index < callHasOutline.length ? callHasOutline[index] : false;
            const hasPattern = Array.isArray(callHasPattern) && index < callHasPattern.length ? callHasPattern[index] : false;
            if (hasOutline) {
              point.update({
                color: '#ffffff',
                borderColor: '$_callColor',
                borderWidth: 2
              }, false);
            } else if (hasPattern) {
              point.update({
                color: {
                  pattern: {
                    path: {
                      d: diagonalPattern,
                      stroke: '#ffffff',
                      strokeWidth: 1.5
                    },
                    backgroundColor: '$_callColor',
                    width: 10,
                    height: 10,
                    opacity: 1
                  }
                }
              }, false);
            }
          });
          
          // Apply outline/pattern to put base bars (series 2). Outline takes precedence.
          chart.series[2].data.forEach(function(point, index) {
            const hasOutline = Array.isArray(putHasOutline) && index < putHasOutline.length ? putHasOutline[index] : false;
            const hasPattern = Array.isArray(putHasPattern) && index < putHasPattern.length ? putHasPattern[index] : false;
            if (hasOutline) {
              point.update({
                color: '#ffffff',
                borderColor: '$_putColor',
                borderWidth: 2
              }, false);
            } else if (hasPattern) {
              point.update({
                color: {
                  pattern: {
                    path: {
                      d: diagonalPattern,
                      stroke: '#ffffff',
                      strokeWidth: 1.5
                    },
                    backgroundColor: '$_putColor',
                    width: 10,
                    height: 10,
                    opacity: 1
                  }
                }
              }, false);
            }
          });
          
          chart.redraw();
        });
      ''';
  }

  @override
  Widget build(BuildContext context) {
    final options = HighchartsOptions(
      chart: HighchartsChartOptions(
        type: 'column',
        backgroundColor: _chartBackgroundColor,
        height: _chartHeight,
      ),
      title: HighchartsTitleOptions(text: ''),
      xAxis: <HighchartsXAxisOptions>[
        HighchartsXAxisOptions(
          offset: 16,
          title: HighchartsXAxisTitleOptions(
            offset: -6,
            text:
                '<span style="background:#F4F4F4;padding:2px 6px;border-radius:4px;">% Strike</span>',
            useHTML: true,
            align: 'high',
          ),
          lineWidth: 0,
          categories: categories,
          labels: HighchartsXAxisLabelsOptions(),

          plotLines: [
            HighchartsXAxisPlotLinesOptions(
              value: 3456,
              color: '#007A27',
              width: 2,
              dashStyle: 'dot',
              label: HighchartsXAxisPlotLinesLabelOptions(
                style: {"backgroundColor": "#F7F7F7", "padding": "2px"},
                useHTML: true,
                text: "Nifty(23100)",
                align: 'center',
                verticalAlign: 'top',
                y: 30,
                x: -45,
                rotation: 0,
                textAlign: 'center',
              ),
            ),
          ],
        ),
      ],
      yAxis: <HighchartsYAxisOptions>[
        HighchartsYAxisOptions(
          offset: 13,
          title: HighchartsYAxisTitleOptions(
            offset: -6,
            text:
                '<span style="background:#F4F4F4;padding:2px 6px;border-radius:4px;">Open Interest</span>',
            align: 'high',
            margin: 0,

            useHTML: true,
          ),
          labels: HighchartsYAxisLabelsOptions(
            formatter: HighchartsCallback(
              null,
              'return (window._tickFormatter ? window._tickFormatter(this.value) : (typeof _tickFormatter !== "undefined" ? _tickFormatter(this.value) : this.value));',
            ),
          ),
        ),
      ],
      legend: HighchartsLegendOptions(
        align: 'left',
        verticalAlign: 'left',
        layout: 'horizontal',
        symbolWidth: 12,
        symbolHeight: 12,
        itemDistance: 20,
        y: -10,
        x: 50,
      ),
      plotOptions: HighchartsPlotOptions(
        column: HighchartsColumnSeriesOptions(
          borderWidth: 0,
          borderRadius: {'radius': 0},
          grouping: false, // Disable grouping for overlay effect
          pointPadding: 0.1,
          groupPadding: 0.2,
        ),
      ),
      series: <HighchartsSeries>[
        // Call base bars (full height, can have patterns)
        HighchartsColumnSeries(
          name: 'Call OI',
          data: _xyWithOffset(callBaseData, -_xOffset),
          options: HighchartsColumnSeriesOptions(
            color: _callColor,
            pointWidth: _pointWidth,
            zIndex: 1,
          ),
        ),
        // Call overlay bars (solid color, smaller height)
        HighchartsColumnSeries(
          data: _xyWithOffset(callOverlayData, -_xOffset),
          options: HighchartsColumnSeriesOptions(
            color: _callColor,
            pointWidth: _pointWidth,
            zIndex: 2,
            showInLegend: false,
          ),
        ),
        // Put base bars (full height, can have patterns)
        HighchartsColumnSeries(
          name: 'Put OI',
          data: _xyWithOffset(putBaseData, _xOffset),
          options: HighchartsColumnSeriesOptions(
            color: _putColor,
            pointWidth: _pointWidth,
            zIndex: 1,
          ),
        ),
        // Put overlay bars (solid color, smaller height)
        HighchartsColumnSeries(
          data: _xyWithOffset(putOverlayData, _xOffset),
          options: HighchartsColumnSeriesOptions(
            color: _putColor,
            pointWidth: _pointWidth,
            zIndex: 2,
            showInLegend: false,
          ),
        ),
        // Legend-only series to show 6 entries
        HighchartsColumnSeries(
          name: 'Call increase',
          data: const [],
          options: HighchartsColumnSeriesOptions(
            color: _callColor,
            pointWidth: _pointWidth,
            showInLegend: true,
            enableMouseTracking: false,
          ),
        ),
        HighchartsColumnSeries(
          name: 'Call Decrease',
          data: const [],
          options: HighchartsColumnSeriesOptions(
            color: '#ffffff',
            borderColor: _callColor,
            borderWidth: 2,
            pointWidth: _pointWidth,
            showInLegend: true,
            enableMouseTracking: false,
          ),
        ),
        HighchartsColumnSeries(
          name: 'Put increase',
          data: const [],
          options: HighchartsColumnSeriesOptions(
            color: _putColor,
            pointWidth: _pointWidth,
            showInLegend: true,
            enableMouseTracking: false,
          ),
        ),
        HighchartsColumnSeries(
          name: 'Put Decrease',
          data: const [],
          options: HighchartsColumnSeriesOptions(
            color: '#ffffff',
            borderColor: _putColor,
            borderWidth: 2,
            pointWidth: _pointWidth,
            showInLegend: true,
            enableMouseTracking: false,
          ),
        ),
      ],
      credits: HighchartsCreditsOptions(enabled: false),
      tooltip: HighchartsTooltipOptions(
        shared: true,
        backgroundColor: 'rgba(255, 255, 255, 0.95)',
        borderColor: '#ccc',
        borderRadius: 3,
        formatter: HighchartsCallback(null, '''
          let s = '<b>' + this.x + '</b>';
          this.points.forEach(function(point) {
            let value = point.y;
            let formattedValue = (window._tickFormatter ? window._tickFormatter(value) : (typeof _tickFormatter !== 'undefined' ? _tickFormatter(value) : value.toString()));
            s += '<br/><span style="color:' + point.color + '">' + point.series.name + ': ' + formattedValue + '</span>';
          });
          return s;
        '''),
      ),
    );

    return HighchartsChart(
      options,
      javaScriptModules: [
        'https://code.highcharts.com/highcharts.js',
        'https://code.highcharts.com/modules/pattern-fill.js',
      ],
      javaScript: _customizeChart(),
    );
  }
}
