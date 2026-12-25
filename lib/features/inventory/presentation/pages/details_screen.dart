import 'package:flutter/material.dart';
import '../../../../main.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appController,
      builder: (context, _) {
        final controller = appController;
        return Scaffold(
          appBar: AppBar(title: const Text('Details'), elevation: 0),
          body: SingleChildScrollView(
            child:
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: 12,
            children: [
              Card(
                elevation: 0,
                color: const Color(0xFF161B26),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(color: const Color(0xFF262F42)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                    Text(
                      'Task #402 · Ready for Sync',
                      textAlign: TextAlign.left,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFFF8FAFC)),
                    ),
                      const SizedBox(height: 10),
                    Text(
                      'Updated locally and queued for cloud sync.',
                      textAlign: TextAlign.left,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF94A3B8)),
                    ),
                      const SizedBox(height: 10),
                    LinearProgressIndicator(value: (controller.sliderValue / 100).clamp(0.0, 1.0), minHeight: 6),
                    ],
                  ),
                ),
              ),
              OutlinedButton(
                onPressed: () => controller.resetCounter(),
                child: const Text('Reset Counter'),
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
