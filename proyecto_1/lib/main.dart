import 'package:flutter/material.dart';

// Se importan todas las pantallas para poder definir las rutas de navegación.
import 'screens/hub_screen.dart';
import 'screens/practices_index_screen.dart';
import 'screens/kit_index_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/practices/practice_1.dart';
import 'screens/practices/practice_2.dart';
import 'screens/practices/practice_3.dart';
import 'screens/practices/practice_4.dart';
import 'screens/practices/practice_5.dart';
import 'screens/kit/notes_screen.dart';
import 'screens/kit/bmi_calculator_screen.dart';
import 'screens/kit/gallery_screen.dart';
import 'screens/kit/odd_even_screen.dart';

// La función main() inicia la aplicación.
void main() {
  runApp(const MyApp());
}

// MyApp es el widget raíz. Sigue siendo un StatefulWidget para
// poder gestionar el cambio de tema (claro/oscuro) desde cualquier parte de la app.
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

  // Este método estático permite que otros widgets accedan al estado de MyApp
  // para poder llamar a la función changeTheme.
  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  // --- CAMBIO AÑADIDO ---
  // Getter público para que otros archivos puedan leer el estado del tema
  // sin poder modificar la variable _themeMode directamente.
  ThemeMode get currentThemeMode => _themeMode;

  // Función para cambiar el tema de la aplicación.
  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portafolio Flutter',
      // Definición de temas
      theme: ThemeData(
        brightness: Brightness.light,
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      themeMode: _themeMode,
      debugShowCheckedModeBanner: false,
      
      // --- Definición de Rutas Nombradas ---
      // La ruta inicial es la pantalla principal o Hub.
      initialRoute: '/',
      routes: {
        '/': (context) => const HubScreen(),
        '/practices': (context) => const PracticesIndexScreen(),
        '/practice1': (context) => const Practice1Screen(),
        '/practice2': (context) => const Practice2Screen(),
        '/practice3': (context) => const Practice3ScreenForm(),
        '/practice4': (context) => const Practice4ScreenFormList(),
        '/practice5': (context) => const Practice5ScreenRPS(),
        '/project': (context) => const KitIndexScreen(),
        '/project/notes': (context) => const KitNotesScreen(),
        '/project/imc': (context) => const KitBMICalculatorScreen(),
        '/project/gallery': (context) => const KitGalleryScreen(),
        '/project/game': (context) => const KitOddEvenScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}