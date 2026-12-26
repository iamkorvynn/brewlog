import 'package:material_ui/material_ui.dart';

import 'data/brewlog_database.dart';
import 'data/brewlog_repository.dart';
import 'screens/splash_screen.dart';
import 'state/brewlog_controller.dart';
import 'theme/brew_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final database = BrewLogDatabase.persistent();
  final repository = BrewLogRepository(database);
  final controller = BrewLogController(repository);
  runApp(BrewLogApp(controller: controller));
}

/// Root widget for BrewLog.
class BrewLogApp extends StatelessWidget {
  const BrewLogApp({
    super.key,
    required this.controller,
    this.home,
  });

  final BrewLogController controller;
  final Widget? home;

  @override
  Widget build(BuildContext context) {
    return BrewLogScope(
      controller: controller,
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          return MaterialApp(
            title: 'BrewLog',
            debugShowCheckedModeBanner: false,
            theme: BrewTheme.light(),
            darkTheme: BrewTheme.dark(),
            themeMode: controller.themeMode,
            home: home ?? const SplashScreen(),
          );
        },
      ),
    );
  }
}
