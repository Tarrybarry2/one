import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/category_provider.dart';
import 'providers/routine_provider.dart';
import 'screens/routine_list_screen.dart';
import 'screens/manage_categories_screen.dart';
import 'screens/edit_routine_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RoutineApp());
}

class RoutineApp extends StatelessWidget {
  const RoutineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CategoryProvider()..init()),
        ChangeNotifierProvider(create: (_) => RoutineProvider()..init()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Routine Tracker',
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFF6A11CB),
          brightness: Brightness.light,
          useMaterial3: true,
        ),
        routes: {
          '/': (_) => const RoutineListScreen(),
          ManageCategoriesScreen.route: (_) => const ManageCategoriesScreen(),
          EditRoutineScreen.route: (_) => const EditRoutineScreen(),
        },
      ),
    );
  }
}
