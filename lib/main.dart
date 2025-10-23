/// Highcharts Demo
library;

import 'package:chartsfyers/new_bar_chart.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bubble Chart Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: '4-Quadrant Business Matrix'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            //LineChart(),F
            //BarParabolaChart(),
            //BubbleChart3D(),
            BarPatternChart(
              title: 'Options Open Interest Chart',
              categories: [
                '22400',
                '22630',
                '22850',
                '23070',
                '23300',
                '23530',
                '23760',
                '23990',
                '24220',
                '24450',
                '24500',
                '25000',
                '25500',
                '25600',
                '25650',
                '25850',
              ],
              // Base bars (full height, can show patterns)
              callBaseData: [
                38000,
                4000,
                60000,
                12000,
                45000,
                38000,
                36000,
                38000,
                85000,
                76000,
                102000,
                101000,
                102000,
                12000,
                14000,
                15000,
              ],
              // Overlay bars (solid color, smaller height to show pattern underneath)
              callOverlayData: [
                35000, // Leave 3000 exposed for pattern
                4000, // Full overlay (no pattern)
                55000, // Leave 5000 exposed for pattern
                12000, // Full overlay (no pattern)
                45000, // Full overlay (no pattern)
                38000, // Full overlay (no pattern)
                36000, // Full overlay (no pattern)
                38000, // Full overlay (no pattern)
                85000, // Full overlay (no pattern)
                70000, // Leave 6000 exposed for pattern
                102000, // Full overlay (no pattern)
                101000, // Full overlay (no pattern)
                95000, // Leave 7000 exposed for pattern
                12000, // Full overlay (no pattern)
                14000, // Full overlay (no pattern)
                15000, // Full overlay (no pattern)
              ],
              putBaseData: [
                8000,
                1000,
                23000,
                2000,
                7000,
                9000,
                8000,
                9000,
                71000,
                26000,
                124000,
                189000,
                66000,
                26000,
                26000,
                4000,
              ],
              putOverlayData: [
                8000, // Full overlay (no pattern)
                1000, // Full overlay (no pattern)
                23000, // Full overlay (no pattern)
                2000, // Full overlay (no pattern)
                7000, // Full overlay (no pattern)
                9000, // Full overlay (no pattern)
                8000, // Full overlay (no pattern)
                9000, // Full overlay (no pattern)
                71000, // Full overlay (no pattern)
                26000, // Full overlay (no pattern)
                118000, // Leave 6000 exposed for outline (118000 < 124000)
                180000, // Leave 9000 exposed for pattern
                62000, // Leave 4000 exposed for outline (62000 < 66000)
                26000, // Full overlay (no pattern)
                26000, // Full overlay (no pattern)
                4000, // Full overlay (no pattern)
              ],
              // Patterns only show on base bars where overlay is smaller
              callHasPattern: [
                true, // Pattern will show (35000 < 38000)
                false, // No pattern
                true, // Pattern will show (55000 < 60000)
                false, // No pattern
                false, // No pattern
                false, // No pattern
                false, // No pattern
                false, // No pattern
                false, // No pattern
                true, // Pattern will show (70000 < 76000)
                false, // No pattern
                false, // No pattern
                true, // Pattern will show (95000 < 102000)
                false, // No pattern
                false, // No pattern
                false, // No pattern
              ],
              putHasPattern: [
                false, // No pattern
                false, // No pattern
                false, // No pattern
                false, // No pattern
                false, // No pattern
                false, // No pattern
                false, // No pattern
                false, // No pattern
                false, // No pattern
                false, // No pattern
                false, // No pattern
                true, // Pattern will show (180000 < 189000)
                false, // No pattern
                false, // No pattern
                false, // No pattern
                false, // No pattern
              ],
              // Outline flags (white fill + colored border). Ensure overlay < base to see it.
              callHasOutline: [
                true, // Will show outline (35000 < 38000)
                false,
                false, // Keep pattern visible at index 2
                false,
                false,
                false,
                false,
                false,
                false,
                true, // Will show outline (70000 < 76000)
                false,
                false,
                false, // Keep pattern visible at index 12
                false,
                false,
                false,
              ],
              putHasOutline: [
                false,
                false,
                false,
                false,
                false,
                false,
                false,
                false,
                false,
                false,
                true, // Will show outline (118000 < 124000)
                false, // Keep pattern visible at index 11
                true, // Will show outline (62000 < 66000)
                false,
                false,
                false,
              ],
            ),
          ],
        ),
      ),
    );
  }
}
