import 'package:flutter/material.dart';
import '../../features/inventory/presentation/pages/home_screen.dart';
import '../../features/inventory/presentation/pages/details_screen.dart';
import '../../features/inventory/presentation/pages/settings_screen.dart';

class AppRouter {
  static const String initialRoute = '/home_screen';

  static Map<String, WidgetBuilder> get routes => {
        '/home_screen': (_) => const HomeScreen(),
        '/details_screen': (_) => const DetailsScreen(),
        '/settings_screen': (_) => const SettingsScreen(),
      };
}
