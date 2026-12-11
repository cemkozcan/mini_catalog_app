import 'package:material_ui/material_ui.dart';
import 'package:mini_catalog_app/views/discover_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const DiscoverPage());
  }
}
