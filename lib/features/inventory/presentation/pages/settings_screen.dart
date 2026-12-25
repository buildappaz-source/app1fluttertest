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
          appBar: AppBar(title: const Text('Settings'), elevation: 0),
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
                title: const Text('Background Sync'),
                value: controller.syncEnabled,
                onChanged: (v) => controller.toggleSync(v),
              ),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Offline Cache'),
                value: controller.featureChecked,
                onChanged: (v) => controller.toggleChecked(v ?? false),
              ),
              Slider(
                min: 0,
                max: 100,
                value: controller.sliderValue.clamp(0, 100),
                onChanged: (v) => controller.setSliderValue(v),
              ),
              Divider(thickness: 1, height: 16),
              ListTile(
                leading: const Icon(Icons.widgets_outlined),
                title: const Text('App Version'),
                subtitle: const Text('Semantic release channel'),
                trailing: const Text('1.0.0'),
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
