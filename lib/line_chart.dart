import 'package:flutter/material.dart';
import 'package:highcharts_flutter/highcharts.dart';

 class LineChart extends StatelessWidget{
  @override
  Widget build(BuildContext context) {


    return     HighchartsChart(
              HighchartsOptions(
                connectors: HighchartsConnectorsOptions(enabled: false),
                accessibility: HighchartsAccessibilityOptions(
                  enabled: false,
                  point: HighchartsAccessibilityPointOptions(),
                ),
                title: HighchartsTitleOptions(text: ''),
                subtitle: HighchartsSubtitleOptions(text: ''),

                yAxis: [
                  HighchartsYAxisOptions(
                    title: HighchartsYAxisTitleOptions(
                      text: 'PCR',
                      offset: -30,
                      x: 30,
                      reserveSpace: false,
                      align: 'high',
                    ),
                    min: 0.50,
                    max: 2.20,
                    tickInterval: 0.10,
                  ),

                  HighchartsYAxisOptions(
                    opposite: true,
                    title: HighchartsYAxisTitleOptions(
                      text: 'Price',
                      offset: -55,
                      x: -55,
                      reserveSpace: false,
                      align: 'high',
                    ),
                    min: 23400.00,
                    max: 23900.00,
                    tickInterval: 50,
                  ),
                ],

                xAxis: [
                  HighchartsXAxisOptions(
                    type: 'datetime',
                    tickInterval: 10 * 60 * 1000, // 10 minutes in milliseconds
                    labels: HighchartsXAxisLabelsOptions(
                      format: '{value:%H:%M}',
                    ),
                    accessibility: HighchartsXAxisAccessibilityOptions(
                      rangeDescription: 'Time in Hours',
                    ),
                  ),
                ],
                legend: HighchartsLegendOptions(
                  symbolRadius: 6, // Half of symbolHeight for perfect circles
                  symbolWidth: 12,
                  symbolHeight: 12,
                  layout: 'horizontal',
                  align: 'left',
                  verticalAlign: 'top',
                  floating: false,
                  squareSymbol:
                      true, // Ensures width equals height for circular symbols
                  x: 40,
                  y: 0,
                ),

                plotOptions: HighchartsPlotOptions(
                  series: HighchartsSeriesOptions(
                    pointStart: DateTime.now()
                        .millisecondsSinceEpoch, // Start from current time
                    pointInterval: 10 * 60 * 1000, // 10 minutes in milliseconds
                    marker: HighchartsSeriesMarkerOptions(
                      enabled: false,
                      symbol: 'circle',
                      radius: 4,
                      fillColor: '#808080',
                    ),
                    states: HighchartsSeriesStatesOptions(
                      hover: HighchartsSeriesStatesHoverOptions(),
                    ),
                  ),
                ),
                tooltip: HighchartsTooltipOptions(
                  shared: true,
                  crosshairs: true,
                  borderWidth: 1,
                  borderRadius: 5,
                ),
                series: [
                  // PCR Series (Dark Blue)
                  HighchartsLineSeries(
                    options: HighchartsLineSeriesOptions(
                      marker: HighchartsSeriesMarkerOptions(
                        enabled: false,
                        symbol: 'circle',
                        radius: 4,
                        fillColor: '#808080',
                      ),
                      legendSymbol: 'circle',
                      color: '#1f77b4',
                      lineWidth: 2,
                      yAxis: 0,
                    ),
                    name: 'PCR',
                    dataPoints: [
                      HighchartsLineSeriesDataOptions(y: 1.15),
                      HighchartsLineSeriesDataOptions(y: 1.18),
                      HighchartsLineSeriesDataOptions(y: 1.12),
                      HighchartsLineSeriesDataOptions(y: 1.25),
                      HighchartsLineSeriesDataOptions(y: 1.28),
                      HighchartsLineSeriesDataOptions(y: 1.22),
                      HighchartsLineSeriesDataOptions(y: 1.20),
                      HighchartsLineSeriesDataOptions(y: 1.15),
                      HighchartsLineSeriesDataOptions(y: 1.18),
                      HighchartsLineSeriesDataOptions(y: 1.40),
                      HighchartsLineSeriesDataOptions(y: 1.12),
                      HighchartsLineSeriesDataOptions(y: 1.05),
                      HighchartsLineSeriesDataOptions(y: 1.08),
                      HighchartsLineSeriesDataOptions(y: 1.10),
                      HighchartsLineSeriesDataOptions(y: 1.15),
                      HighchartsLineSeriesDataOptions(y: 1.18),
                      HighchartsLineSeriesDataOptions(y: 1.12),
                      HighchartsLineSeriesDataOptions(y: 1.08),
                      HighchartsLineSeriesDataOptions(y: 1.05),
                      HighchartsLineSeriesDataOptions(y: 1.09),
                    ],
                  ),
                  // INDIAVIX Series (Light Blue/Purple)
                  HighchartsLineSeries(
                    options: HighchartsLineSeriesOptions(
                      marker: HighchartsSeriesMarkerOptions(
                        enabled: false,
                        symbol: 'circle',
                        radius: 4,
                        fillColor: '#808080',
                      ),
                      legendSymbol: 'circle',
                      color: '#aec7e8',
                      lineWidth: 2,
                      yAxis: 0,
                    ),
                    name: 'INDIAVIX',
                    dataPoints: [
                      HighchartsLineSeriesDataOptions(y: 1.45),
                      HighchartsLineSeriesDataOptions(y: 1.52),
                      HighchartsLineSeriesDataOptions(y: 1.58),
                      HighchartsLineSeriesDataOptions(y: 1.62),
                      HighchartsLineSeriesDataOptions(y: 1.65),
                      HighchartsLineSeriesDataOptions(y: 1.68),
                      HighchartsLineSeriesDataOptions(y: 1.70),
                      HighchartsLineSeriesDataOptions(y: 1.68),
                      HighchartsLineSeriesDataOptions(y: 1.65),
                      HighchartsLineSeriesDataOptions(y: 1.58),
                      HighchartsLineSeriesDataOptions(y: 1.52),
                      HighchartsLineSeriesDataOptions(y: 1.45),
                      HighchartsLineSeriesDataOptions(y: 0.98),
                      HighchartsLineSeriesDataOptions(y: 0.95),
                      HighchartsLineSeriesDataOptions(y: 0.92),
                      HighchartsLineSeriesDataOptions(y: 0.98),
                      HighchartsLineSeriesDataOptions(y: 0.95),
                      HighchartsLineSeriesDataOptions(y: 0.92),
                      HighchartsLineSeriesDataOptions(y: 0.96),
                      HighchartsLineSeriesDataOptions(y: 0.98),
                    ],
                  ),
                  // NIFTY Series (Light Orange/Peach) - mapped to right Y-axis
                  HighchartsLineSeries(
                    options: HighchartsLineSeriesOptions(
                      marker: HighchartsSeriesMarkerOptions(
                        enabled: false,
                        symbol: 'circle',
                        radius: 4,
                        fillColor: '#808080',
                      ),
                      legendSymbol: 'circle',
                      color: '#ffbb78',
                      lineWidth: 2,
                      yAxis: 1,
                    ),
                    name: 'NIFTY',
                    dataPoints: [
                      HighchartsLineSeriesDataOptions(y: 23456.56),
                      HighchartsLineSeriesDataOptions(y: 23465.20),
                      HighchartsLineSeriesDataOptions(y: 23478.30),
                      HighchartsLineSeriesDataOptions(y: 23485.40),
                      HighchartsLineSeriesDataOptions(y: 23492.10),
                      HighchartsLineSeriesDataOptions(y: 23505.80),
                      HighchartsLineSeriesDataOptions(y: 23520.40),
                      HighchartsLineSeriesDataOptions(y: 23515.20),
                      HighchartsLineSeriesDataOptions(y: 23508.70),
                      HighchartsLineSeriesDataOptions(y: 23495.30),
                      HighchartsLineSeriesDataOptions(y: 23485.60),
                      HighchartsLineSeriesDataOptions(y: 23478.90),
                      HighchartsLineSeriesDataOptions(y: 23475.20),
                      HighchartsLineSeriesDataOptions(y: 23482.40),
                      HighchartsLineSeriesDataOptions(y: 23488.10),
                      HighchartsLineSeriesDataOptions(y: 23495.70),
                      HighchartsLineSeriesDataOptions(y: 23502.30),
                      HighchartsLineSeriesDataOptions(y: 23498.80),
                      HighchartsLineSeriesDataOptions(y: 23485.40),
                      HighchartsLineSeriesDataOptions(y: 23478.60),
                    ],
                  ),
                  // Max Pain Series (Dark Magenta/Pink) - mapped to right Y-axis
                  HighchartsLineSeries(
                    options: HighchartsLineSeriesOptions(
                      marker: HighchartsSeriesMarkerOptions(
                        enabled: false,
                        symbol: 'circle',
                        radius: 4,
                        fillColor: '#808080',
                      ),
                      legendSymbol: 'circle',
                      color: '#c5b0d5',
                      lineWidth: 2,
                      yAxis: 1,
                    ),
                    name: 'Max pain',
                    dataPoints: [
                      HighchartsLineSeriesDataOptions(y: 23400.00),
                      HighchartsLineSeriesDataOptions(y: 23410.50),
                      HighchartsLineSeriesDataOptions(y: 23425.20),
                      HighchartsLineSeriesDataOptions(y: 23435.80),
                      HighchartsLineSeriesDataOptions(y: 23445.40),
                      HighchartsLineSeriesDataOptions(y: 23455.60),
                      HighchartsLineSeriesDataOptions(y: 23465.30),
                      HighchartsLineSeriesDataOptions(y: 23470.80),
                      HighchartsLineSeriesDataOptions(y: 23465.20),
                      HighchartsLineSeriesDataOptions(y: 23455.90),
                      HighchartsLineSeriesDataOptions(y: 23445.70),
                      HighchartsLineSeriesDataOptions(y: 23435.40),
                      HighchartsLineSeriesDataOptions(y: 23425.80),
                      HighchartsLineSeriesDataOptions(y: 23430.20),
                      HighchartsLineSeriesDataOptions(y: 23435.60),
                      HighchartsLineSeriesDataOptions(y: 23440.90),
                      HighchartsLineSeriesDataOptions(y: 23445.30),
                      HighchartsLineSeriesDataOptions(y: 23440.70),
                      HighchartsLineSeriesDataOptions(y: 23435.20),
                      HighchartsLineSeriesDataOptions(y: 23428.90),
                    ],
                  ),
                ],
              ),
            );
    
  }




  
 }