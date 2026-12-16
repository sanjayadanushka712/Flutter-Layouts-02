import 'package:grocessary_layout_practice/screens/categories.dart';
import 'package:material_ui/material_ui.dart'; // Or 'package:material_ui/material_ui.dart' if using the separate package

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Fixed constructor name

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Categories());
  }
}
