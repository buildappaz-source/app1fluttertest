import 'package:flutter/material.dart';
import '../../../../main.dart';
import 'package:fl_chart/fl_chart.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appController,
      builder: (context, _) {
        final controller = appController;
        return Scaffold(
          appBar: AppBar(title: const Text('Overview'), elevation: 0),
          body: SingleChildScrollView(
            child:
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 12,
            children: [
              Text(
                'Operations Hub',
                textAlign: TextAlign.left,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFFF8FAFC)),
              ),
              Row(
                children: [
                  Expanded(child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0xFF0284C7).withValues(alpha: 0.14), borderRadius: BorderRadius.circular(12)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Active'), Text('24', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))]))),
                  const SizedBox(width: 10),
                  Expanded(child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0xFF0284C7).withValues(alpha: 0.14), borderRadius: BorderRadius.circular(12)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Completed'), Text('92%', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))]))),
                ],
              ),
              SizedBox(
                height: 140,
                child: BarChart(
                  BarChartData(
                    barGroups: [
                      BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 28, color: Color(0xFF0284C7), width: 12)]),
                      BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 54, color: Color(0xFF0284C7), width: 12)]),
                      BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 46, color: Color(0xFF0284C7), width: 12)]),
                      BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 82, color: Color(0xFF0284C7), width: 12)]),
                      BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 67, color: Color(0xFF0284C7), width: 12)]),
                    ],
                  ),
                ),
              ),
              SizedBox(width: double.infinity, child: ElevatedButton(
                onPressed: () => controller.incrementCounter(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0284C7),
                  foregroundColor: const Color(0xFFFFFFFF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Increment Counter'),
              )),
            ],
          ),
          ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => controller.incrementCounter(),
            child: const Icon(Icons.widgets_outlined),
          ),
        );
      },
    );
  }
}
