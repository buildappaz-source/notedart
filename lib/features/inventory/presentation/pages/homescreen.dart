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
          appBar: AppBar(title: const Text('HomeScreen'), elevation: 0),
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
                'HomeScreen',
                textAlign: TextAlign.left,
                maxLines: 2,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Color(0xFFF8FAFC)),
              ),
              Text(
                'Clean Architecture · Material 3 Native Mobile',
                textAlign: TextAlign.left,
                maxLines: 2,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400, color: Color(0xFF94A3B8)),
              ),
              Row(
                children: [
                  Expanded(child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0xFFC4200E).withValues(alpha: 0.14), borderRadius: BorderRadius.circular(12)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Active'), Text('24', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))]))),
                  const SizedBox(width: 10),
                  Expanded(child: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0xFFC4200E).withValues(alpha: 0.14), borderRadius: BorderRadius.circular(12)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Completed'), Text('18', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))]))),
                ],
              ),
              SizedBox(
                height: 126,
                child: BarChart(
                  BarChartData(
                    barGroups: [
                      BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 32, color: Color(0xFFC4200E), width: 12)]),
                      BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 58, color: Color(0xFFC4200E), width: 12)]),
                      BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 44, color: Color(0xFFC4200E), width: 12)]),
                      BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 76, color: Color(0xFFC4200E), width: 12)]),
                      BarChartGroupData(x: 4, barRods: [BarChartRodData(toY: 62, color: Color(0xFFC4200E), width: 12)]),
                      BarChartGroupData(x: 5, barRods: [BarChartRodData(toY: 85, color: Color(0xFFC4200E), width: 12)]),
                      BarChartGroupData(x: 6, barRods: [BarChartRodData(toY: 54, color: Color(0xFFC4200E), width: 12)]),
                    ],
                  ),
                ),
              ),
              Card(
                elevation: 0,
                color: const Color(0xFF131926),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(color: const Color(0xFF243044)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                    Text(
                      'Reaktiv Sayğac: ${controller.counter}',
                      textAlign: TextAlign.left,
                      maxLines: 1,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFFE2E8F0)),
                    ),
                      const SizedBox(height: 10),
                    TextField(
                      obscureText: false,
                      onChanged: (v) => controller.updateNote(v),
                      decoration: InputDecoration(
                        labelText: 'Qeyd',
                        hintText: 'State dəyişikliyi üçün yazın...',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                      const SizedBox(height: 10),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Canlı ADB Sinxronizasiya'),
                      value: controller.syncEnabled,
                      onChanged: (v) => controller.toggleSync(v),
                    ),
                    ],
                  ),
                ),
              ),
              Slider(
                min: 0,
                max: 100,
                value: controller.sliderValue.clamp(0, 100),
                onChanged: (v) => controller.setSliderValue(v),
              ),
              SizedBox(width: double.infinity, child: ElevatedButton(
                onPressed: () => controller.incrementCounter(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC4200E),
                  foregroundColor: const Color(0xFFFFFFFF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Sayğacı Artır'),
              )),
              OutlinedButton(
                onPressed: () => Navigator.of(context).pushNamed('/detailsscreen'),
                child: const Text('Detallar Ekranına Keç'),
              ),
            ],
          ),
          ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () => controller.incrementCounter(),
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}
