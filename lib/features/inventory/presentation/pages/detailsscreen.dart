import 'package:flutter/material.dart';
import '../../../../main.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:shimmer/shimmer.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appController,
      builder: (context, _) {
        final controller = appController;
        return Scaffold(
          appBar: AppBar(title: const Text('DetailsScreen'), elevation: 0),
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
                'DetailsScreen',
                textAlign: TextAlign.left,
                maxLines: 1,
                style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700, color: Color(0xFFF8FAFC)),
              ),
              SizedBox(
                height: 140,
                child: BarChart(
                  BarChartData(
                    barGroups: [
                      BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 35, color: Color(0xFFC4200E), width: 12)]),
                      BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 62, color: Color(0xFFC4200E), width: 12)]),
                      BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 48, color: Color(0xFFC4200E), width: 12)]),
                      BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 80, color: Color(0xFFC4200E), width: 12)]),
                      BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 74, color: Color(0xFFC4200E), width: 12)]),
                      BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 90, color: Color(0xFFC4200E), width: 12)]),
                      BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 64, color: Color(0xFFC4200E), width: 12)]),
                    ],
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.layers_outlined),
                title: const Text('Domain Layer'),
                subtitle: const Text('Entities & UseCases'),
                trailing: const Text('Ready'),
              ),
              Shimmer.fromColors(
                baseColor: const Color(0xFF1E293B),
                highlightColor: const Color(0xFF334155),
                child: Container(height: 68, decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(12))),
              ),
              SizedBox(width: double.infinity, child: FilledButton(
                onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Action executed from FlutterCraft UI')),
        );
      },
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF0F766E),
                  foregroundColor: const Color(0xFFFFFFFF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Bildiriş Göstər'),
              )),
            ],
          ),
          ),
          ),
        );
      },
    );
  }
}
