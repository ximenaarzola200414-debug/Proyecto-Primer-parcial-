import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart'; // Importa el Drawer

class HubScreen extends StatelessWidget {
  const HubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Principal'),
      ),
      drawer: const AppDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _HubCard(
              title: 'Prácticas',
              icon: Icons.assignment,
              onTap: () => Navigator.pushNamed(context, '/practices'),
            ),
            const SizedBox(height: 16),
            _HubCard(
              title: 'Proyecto: Kit Offline',
              icon: Icons.construction,
              onTap: () => Navigator.pushNamed(context, '/project'),
            ),
            const SizedBox(height: 16),
            _HubCard(
              title: 'Ajustes',
              icon: Icons.settings,
              onTap: () => Navigator.pushNamed(context, '/settings'),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget privado para las tarjetas del Hub
class _HubCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _HubCard({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Icon(icon, size: 48, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 12),
              Text(title, style: Theme.of(context).textTheme.titleLarge),
            ],
          ),
        ),
      ),
    );
  }
}