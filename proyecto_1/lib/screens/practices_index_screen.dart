import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class PracticesIndexScreen extends StatelessWidget {
  const PracticesIndexScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Índice de Prácticas'),
      ),
      drawer: const AppDrawer(),
      body: ListView(
        padding: const EdgeInsets.all(8.0),
        children: [
          ListTile(
            title: const Text('Práctica 1: Hola Mundo x10'),
            subtitle: const Text('Un contador simple que imprime un texto.'),
            leading: const Icon(Icons.looks_one),
            onTap: () => Navigator.pushNamed(context, '/practice1'),
          ),
          ListTile(
            title: const Text('Práctica 2: Hola Mundo con Botones'),
            subtitle: const Text('Añade y limpia mensajes dinámicamente.'),
            leading: const Icon(Icons.looks_two),
            onTap: () => Navigator.pushNamed(context, '/practice2'),
          ),
          ListTile(
            title: const Text('Práctica 3: Formulario de Registro'),
            subtitle: const Text('Captura de datos de usuario con validación.'),
            leading: const Icon(Icons.looks_3),
            onTap: () => Navigator.pushNamed(context, '/practice3'),
          ),
          ListTile(
            title: const Text('Práctica 4: Lista de Registros'),
            subtitle: const Text('Muestra los datos enviados desde el formulario.'),
            leading: const Icon(Icons.looks_4),
            onTap: () => Navigator.pushNamed(context, '/practice4'),
          ),
          ListTile(
            title: const Text('Práctica 5: Piedra, Papel o Tijera'),
            subtitle: const Text('Juego clásico contra la CPU.'),
            leading: const Icon(Icons.looks_5),
            onTap: () => Navigator.pushNamed(context, '/practice5'),
          ),
        ],
      ),
    );
  }
}