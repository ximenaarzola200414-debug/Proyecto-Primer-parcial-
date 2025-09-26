import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class KitIndexScreen extends StatelessWidget {
  const KitIndexScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Proyecto: Kit Offline'),
      ),
      drawer: const AppDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          ListTile(
            leading: const Icon(Icons.note_add),
            title: const Text('Notas Rápidas'),
            onTap: () => Navigator.pushNamed(context, '/project/notes'),
          ),
          ListTile(
            leading: const Icon(Icons.calculate),
            title: const Text('Calculadora de IMC'),
            onTap: () => Navigator.pushNamed(context, '/project/imc'),
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text('Galería Local'),
            onTap: () => Navigator.pushNamed(context, '/project/gallery'),
          ),
          ListTile(
            leading: const Icon(Icons.casino),
            title: const Text('Juego: Par o Impar'),
            onTap: () => Navigator.pushNamed(context, '/project/game'),
          ),
        ],
      ),
    );
  }
}
