import 'package:flutter/material.dart';
import '../../../../main.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appController,
      builder: (context, _) {
        final controller = appController;
        return Scaffold(
          appBar: AppBar(title: const Text('SettingsScreen'), elevation: 0),
          body: SingleChildScrollView(
            child:
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 12,
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Bildirişlər'),
                value: controller.syncEnabled,
                onChanged: (v) => controller.toggleSync(v),
              ),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: const Text('Tətbiq Versiyası'),
                subtitle: const Text('Release build'),
                trailing: const Text('1.0.0'),
              ),
              OutlinedButton(
                onPressed: () => controller.resetCounter(),
                child: const Text('State Sıfırla'),
              ),
            ],
          ),
          ),
          ),
        );
      },
    );
  }
}
