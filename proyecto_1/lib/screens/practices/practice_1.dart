import 'package:flutter/material.dart';

class Practice1Screen extends StatelessWidget {
  const Practice1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Práctica 1: Hola Mundo x10'),
      ),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Text('${index + 1}'),
            title: const Text('Hola Mundo'),
          );
        },
      ),
    );
  }
}
