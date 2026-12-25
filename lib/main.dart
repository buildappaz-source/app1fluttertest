import 'package:flutter/material.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/inventory/presentation/state/inventory_controller.dart';

final InventoryController appController = InventoryController();

void main() => runApp(const PulseMobileApp());

class PulseMobileApp extends StatelessWidget {
  const PulseMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pulse Mobile',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      initialRoute: AppRouter.initialRoute,
      routes: AppRouter.routes,
    );
  }
}
