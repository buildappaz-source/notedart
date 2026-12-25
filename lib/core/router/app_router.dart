import 'package:flutter/material.dart';
import '../../features/inventory/presentation/pages/homescreen.dart';
import '../../features/inventory/presentation/pages/detailsscreen.dart';
import '../../features/inventory/presentation/pages/settingsscreen.dart';

class AppRouter {
  static const String initialRoute = '/homescreen';

  static Map<String, WidgetBuilder> get routes => {
        '/homescreen': (_) => const HomeScreen(),
        '/detailsscreen': (_) => const DetailsScreen(),
        '/settingsscreen': (_) => const SettingsScreen(),
      };
}
