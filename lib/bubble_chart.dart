import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:highcharts_flutter/highcharts.dart';

class BubbleChart3D extends StatelessWidget {
  final Map<int, Map<String, dynamic>> quadrantData;
  final List<List<num>> seriesData;
  final double height;

  static final Map<int, Map<String, dynamic>> _defaultQuadrantData = {
    1: {
      'name': 'Stars',
      'cornerName': 'Long Buildup',
      'image':
          'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64"><polygon points="32,4 39,24 60,24 42,36 48,56 32,44 16,56 22,36 4,24 25,24" fill="%23f1c40f" stroke="%23b58900" stroke-width="2"/></svg>',
      'gradient': ['#FFB3A7', '#FF6347'],
      'count': 4,
    },
    2: {
      'name': 'Marks',
      'cornerName': 'Short Covering',
      'image':
          'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64"><rect width="64" height="64" fill="none"/><text x="32" y="44" text-anchor="middle" font-size="48" font-family="Arial, Helvetica, sans-serif" fill="%236495ED">?</text></svg>',
      'gradient': ['#B3CCFF', '#6495ED'],
      'count': 4,
    },
    3: {
      'name': 'Dogs',
      'cornerName': 'Long Unwinding',
      'image':
          'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64"><path d="M32 8 V42" stroke="%23e74c3c" stroke-width="6" stroke-linecap="round" fill="none"/><path d="M16 34 L32 56 L48 34" stroke="%23e74c3c" stroke-width="6" stroke-linecap="round" stroke-linejoin="round" fill="none"/></svg>',
      'gradient': ['#A8E6C1', '#3CB371'],
      'count': 4,
    },
    4: {
      'name': 'Cash',
      'cornerName': 'Short Buildup',
      'image':
          'data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64"><rect width="64" height="64" fill="none"/><text x="32" y="44" text-anchor="middle" font-size="48" font-family="Arial, Helvetica, sans-serif" fill="%23f39c12">\$</text></svg>',
      'gradient': ['#FDEDED', '#B22602'],
      'count': 4,
    },
  };

  static const List<List<num>> _defaultSeriesData = [
    [85, 75, 25],
    [78, 82, 30],
    [72, 65, 20],
    [65, 58, 35],
    [-45, 68, 18],
    [-32, 85, 12],
    [-58, 42, 25],
    [-28, 75, 30],
    [-45, -35, 45],
    [-68, -52, 38],
    [-32, -28, 42],
    [-75, -65, 50],
    [85, -25, 48],
    [72, -42, 45],
    [58, -18, 38],
    [92, -55, 50],
  ];

  BubbleChart3D({
    super.key,
    Map<int, Map<String, dynamic>>? quadrantData,
    List<List<num>>? seriesData,
    this.height = 600,
  }) : quadrantData = quadrantData ?? _defaultQuadrantData,
       seriesData = seriesData ?? _defaultSeriesData;

  @override
  Widget build(BuildContext context) {
    final String quadrantDataJson = jsonEncode(
      quadrantData.map((key, value) => MapEntry(key.toString(), value)),
    );
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        height: height, // Configurable height
        child: HighchartsChart(
          HighchartsOptions(
            credits: HighchartsCreditsOptions(enabled: false),
            chart: HighchartsChartOptions(
              type: 'bubble',
              zoomType: 'xy',
              backgroundColor: '#ffffff',
            ),
            title: HighchartsTitleOptions(text: ''),
            subtitle: HighchartsSubtitleOptions(text: ''),
            xAxis: [
              HighchartsXAxisOptions(
                title: HighchartsXAxisTitleOptions(
                  text:
                      '<span style="background:#F4F4F4;padding:2px 6px;border-radius:4px;">Strike</span>',
                  align: 'middle',
                  margin: 0,
                  y: -8,
                  useHTML: true,
                ),
                gridLineWidth: 0,
                min: -100,
                max: 100,
                tickInterval: 25,
                offset: 40,
                tickLength: 0,
                tickWidth: 0,
                minorTickLength: 0,
                lineWidth: 1,
                lineColor: '#9F9F9F',
                labels: HighchartsXAxisLabelsOptions(
                  reserveSpace: false,
                  x: 0,
                  y: -16, // sit on top of x-axis line
                  format: '{value}%',
                ),
                plotLines: [
                  HighchartsXAxisPlotLinesOptions(
                    value: 0,
                    color: '#F4F4F4',
                    width: 2,
                    zIndex: 4,
                    dashStyle: 'Solid',

                    label: HighchartsXAxisPlotLinesLabelOptions(
                      text: '',
                      align: 'right',
                      style: {'color': 'black', 'fontWeight': 'bold'},
                    ),
                  ),
                ],
              ),
            ],
            yAxis: [
              HighchartsYAxisOptions(
                title: HighchartsYAxisTitleOptions(
                  text:
                      '<span style="background:#F4F4F4;padding:2px 6px;border-radius:4px;">% change in price</span>',
                  useHTML: true,
                  align: 'middle',
                  x: 15,
                ),
                min: -100,
                max: 100,
                tickInterval: 25,
                gridLineWidth: 0,
                lineWidth: 1,
                lineColor: '#9F9F9F',
                offset: 40,
                labels: HighchartsYAxisLabelsOptions(
                  reserveSpace: false,
                  align: 'left',
                  x: 12, // small inside offset to avoid overlap
                  format: '{value}%',
                ),
                plotLines: [
                  HighchartsYAxisPlotLinesOptions(
                    value: 0,
                    color: '#F4F4F4',
                    width: 2,
                    zIndex: 4,
                    dashStyle: 'Solid',
                    label: HighchartsXAxisPlotLinesLabelOptions(
                      text: '',
                      align: 'right',
                      style: {'color': 'black', 'fontWeight': 'bold'},
                    ),
                  ),
                ],
              ),
            ],
            tooltip: HighchartsTooltipOptions(
              useHTML: true,
              headerFormat: '<table>',
              pointFormat:
                  '<tr><th colspan="2"><h3>Company Details</h3></th></tr>'
                  '<tr><th>Performance:</th><td>{point.x}</td></tr>'
                  '<tr><th>Growth Rate:</th><td>{point.y}</td></tr>'
                  '<tr><th>Risk Level:</th><td>{point.z}</td></tr>',
              footerFormat: '</table>',
              followPointer: true,
            ),
            plotOptions: HighchartsPlotOptions(
              bubble: HighchartsBubbleSeriesOptions(
                minSize: 60,
                maxSize: 60,
                zMin: 5,
                zMax: 50,
              ),
            ),
            legend: HighchartsLegendOptions(
              enabled:
                  false, // Disabled since we have a single series with custom quadrant colors
            ),
            series: [
              // Single series configured from constructor
              HighchartsBubbleSeries(name: 'Companies', data: seriesData),
            ],
          ),
          javaScriptModules: const [
            'https://code.highcharts.com/highcharts.js',
            'https://code.highcharts.com/highcharts-more.js',
          ],
          javaScript:
              '''
            // Quadrant definitions injected from Dart constructor
            const quadrantData = $quadrantDataJson;

            // Function to get quadrant for a data point index
            function getQuadrant(index) {
              if (index < 4) return 1;      // Quadrant 1: indices 0-3
              if (index < 8) return 2;      // Quadrant 2: indices 4-7
              if (index < 12) return 3;     // Quadrant 3: indices 8-11
              return 4;                     // Quadrant 4: indices 12-15
            }

            // Apply quadrant radial gradients on initial load using official Highcharts color objects
            Highcharts.addEvent(Highcharts.Chart, 'load', function () {
              const chart = this;
              console.log( "CHARTT ",chart);
              if (chart.series && chart.series[0] && chart.series[0].points) {
                chart.series[0].points.forEach((point, index) => {
                  const quadrant = getQuadrant(index);
                  const info = quadrantData[quadrant];
                  if (!info) return;
                  point.update({
                    color: {
                      // Shift focal point towards top-left for angled effect
                      radialGradient: { cx: 0.1, cy: 0.1, r: 0.8 },
                      stops: [
                        // Darker first at center, lighter at edge
                        [0, info.gradient[1]],
                        [1, info.gradient[0]]
                      ]
                    }
                  }, false);
                });
                chart.redraw();
              }

              // Define SVG arrowhead markers once
              if (!chart.hasAxisArrowMarkers) {
                chart.renderer.definition({
                  tagName: 'marker',
                  id: 'axis-arrow-end',
                  markerWidth: 8,
                  markerHeight: 8,
                  refX: 8,
                  refY: 4,
                  orient: 'auto',
                  children: [{
                    tagName: 'path',
                    d: 'M 0 0 L 8 4 L 0 8',
                    fill: 'none',
                    stroke: '#9F9F9F',
                    'stroke-width': 1,
                    'stroke-linejoin': 'round'
                  }]
                });

                chart.renderer.definition({
                  tagName: 'marker',
                  id: 'axis-arrow-start',
                  markerWidth: 8,
                  markerHeight: 8,
                  refX: 0,
                  refY: 4,
                  orient: 'auto',
                  children: [{
                    tagName: 'path',
                    d: 'M 8 0 L 0 4 L 8 8',
                    fill: 'none',
                    stroke: '#9F9F9F',
                    'stroke-width': 1,
                    'stroke-linejoin': 'round'
                  }]
                });

                chart.hasAxisArrowMarkers = true;
              }

              // Attach markers to axis lines (both ends)
              function applyAxisLineArrows() {
                if (chart.xAxis && chart.xAxis[0] && chart.xAxis[0].axisLine) {
                  chart.xAxis[0].axisLine.attr({
                    'marker-start': 'url(#axis-arrow-start)',
                    'marker-end': 'url(#axis-arrow-end)'
                  });
                }
                if (chart.yAxis && chart.yAxis[0] && chart.yAxis[0].axisLine) {
                  chart.yAxis[0].axisLine.attr({
                    'marker-start': 'url(#axis-arrow-start)',
                    'marker-end': 'url(#axis-arrow-end)'
                  });
                }
              }

              applyAxisLineArrows();
            });

            // Custom JavaScript for adding images and text inside bubbles
            Highcharts.addEvent(Highcharts.Chart, 'render', function () {
              const chart = this;

              // Destroy previous overlays
              if (chart.customOverlays) {
                chart.customOverlays.forEach(o => o.destroy());
              }
              chart.customOverlays = [];

              // Only process if we have series data
              if (chart.series && chart.series[0] && chart.series[0].points) {
                chart.series[0].points.forEach((point, index) => {
                  if (!point.graphic) return;

                  const cx = point.plotX + chart.plotLeft;
                  const cy = point.plotY + chart.plotTop;
                  const r = 30; // bubble radius
                  const quadrant = getQuadrant(index);
                  const quadrantInfo = quadrantData[quadrant];

                  // Gradient is applied via point color in the load event above

                  // Add image inside bubble
                  if (quadrantInfo.image) {
                    const imgSize = r * 0.6;
                    const img = chart.renderer.image(
                      quadrantInfo.image,
                      cx - imgSize / 2,
                      cy - imgSize / 2 - 5, // slightly higher to make room for text
                      imgSize,
                      imgSize
                    ).add();
                    chart.customOverlays.push(img);
                  }

                  // Add text inside bubble
                  if (quadrantInfo.name) {
                    const label = chart.renderer.text(
                      quadrantInfo.name,
                      cx,
                      cy + 18 // slightly lower to center text with image
                    )
                      .attr({ 
                        align: 'center',
                        'text-anchor': 'middle'
                      })
                      .css({ 
                        color: 'black', 
                        fontSize: '9px', 
                        fontWeight: 'bold',
                        textAlign: 'center'
                      })
                      .add();
                    chart.customOverlays.push(label);
                  }
                });
              }

              // Add quadrant corner labels inside the plot area
              const padding = 10;
              const corners = [
                { quadrant: 2, x: chart.plotLeft + padding, y: chart.plotTop + padding, align: 'left', valign: 'top' },    // Top-Left
                { quadrant: 1, x: chart.plotLeft + chart.plotWidth - padding, y: chart.plotTop + padding, align: 'right', valign: 'top' }, // Top-Right
                { quadrant: 3, x: chart.plotLeft + padding, y: chart.plotTop + chart.plotHeight - padding, align: 'left', valign: 'bottom' },  // Bottom-Left
                { quadrant: 4, x: chart.plotLeft + chart.plotWidth - padding, y: chart.plotTop + chart.plotHeight - padding, align: 'right', valign: 'bottom' } // Bottom-Right
              ];

              corners.forEach(cfg => {
                const info = quadrantData[cfg.quadrant];
                if (!info) return;
                const text = (info.cornerName || info.name);
                const label = chart.renderer.label(
                  text,
                  cfg.x,
                  cfg.y,
                  'rect'
                )
                  .attr({
                    padding: 6,
                    r: 4,
                    zIndex: 7,
                    fill: '#F0F9FF' // background color
                  })
                  .css({
                    color: '#0277B6', // text color
                    fontSize: '12px',
                    fontWeight: 'bold'
                  })
                  .add();

                const box = label.getBBox();
                if (cfg.align === 'right') {
                  label.attr({ x: cfg.x - box.width });
                }
                if (cfg.valign === 'bottom') {
                  label.attr({ y: cfg.y - box.height });
                }

                chart.customOverlays.push(label);
              });

              // Re-attach arrowhead markers after re-render (no new shapes created)
              if (chart.xAxis && chart.xAxis[0] && chart.xAxis[0].axisLine) {
                chart.xAxis[0].axisLine.attr({
                  'marker-start': 'url(#axis-arrow-start)',
                  'marker-end': 'url(#axis-arrow-end)'
                });
              }
              if (chart.yAxis && chart.yAxis[0] && chart.yAxis[0].axisLine) {
                chart.yAxis[0].axisLine.attr({
                  'marker-start': 'url(#axis-arrow-start)',
                  'marker-end': 'url(#axis-arrow-end)'
                });
              }
            });


            // Custom tooltip formatter to show quadrant names
            // Highcharts.setOptions({
            //   tooltip: {
            //     formatter: function() {
            //       const quadrant = getQuadrant(this.point.index);
            //       const quadrantInfo = quadrantData[quadrant];
            //       const quadrantName = quadrantInfo ? (quadrantInfo.cornerName || quadrantInfo.name) : 'Unknown';
            //       return '<table>' +
            //         '<tr><th colspan="2"><h3>' + quadrantName + '</h3></th></tr>' +
            //         '<tr><th>Performance:</th><td>' + this.x + '</td></tr>' +
            //         '<tr><th>Growth Rate:</th><td>' + this.y + '</td></tr>' +
            //         '<tr><th>Risk Level:</th><td>' + this.point.z + '</td></tr>' +
            //         '</table>';
            //     }
            //   }
            // });
          ''',
        ),
      ),
    );
  }
}
