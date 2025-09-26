import 'package:flutter/material.dart';
import '../main.dart'; // Importa main.dart para acceder a MyApp.of(context)
import '../widgets/app_drawer.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtiene la instancia del estado de MyApp para poder cambiar el tema.
    final themeNotifier = MyApp.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ajustes y Acerca de'),
      ),
      drawer: const AppDrawer(),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Tema Oscuro'),
            // --- CAMBIO AÑADIDO ---
            // Usamos el getter público 'currentThemeMode' en lugar de la variable privada.
            value: themeNotifier.currentThemeMode == ThemeMode.dark,
            onChanged: (isDark) {
              themeNotifier.changeTheme(isDark ? ThemeMode.dark : ThemeMode.light);
            },
            secondary: const Icon(Icons.brightness_6),
          ),
          ListTile(
            title: const Text('Acerca de'),
            leading: const Icon(Icons.info_outline),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'Portafolio Flutter',
                applicationVersion: '1.0.0',
                children: [
                  const Text('Desarrollado por: Ximena Arzola'),
                  const Text('Este es un proyecto de demostración que integra múltiples prácticas y un kit de herramientas offline.'),
                ]
              );
            },
          )
        ],
      ),
    );
  }
}