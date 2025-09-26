import 'package:flutter/material.dart';

// El Drawer se extrajo a su propio widget para ser reutilizable.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              'Menú Principal',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Inicio (Hub)'),
            onTap: () {
              Navigator.popAndPushNamed(context, '/');
            },
          ),
          ListTile(
            leading: const Icon(Icons.list_alt),
            title: const Text('Índice de Prácticas'),
            onTap: () {
              Navigator.popAndPushNamed(context, '/practices');
            },
          ),
          ListTile(
            leading: const Icon(Icons.build),
            title: const Text('Proyecto (Kit Offline)'),
            onTap: () {
              Navigator.popAndPushNamed(context, '/project');
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Ajustes / Acerca de'),
            onTap: () {
              Navigator.popAndPushNamed(context, '/settings');
            },
          ),
        ],
      ),
    );
  }
}