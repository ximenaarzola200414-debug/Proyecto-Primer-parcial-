import 'package:flutter/material.dart';
import '../../services/form_data_service.dart';

class Practice4ScreenFormList extends StatelessWidget {
  const Practice4ScreenFormList({super.key});

  @override
  Widget build(BuildContext context) {
    final users = FormDataService.users;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Práctica 4: Lista de Registros'),
      ),
      body: users.isEmpty
          ? const Center(
              child: Text('Aún no hay usuarios registrados.'),
            )
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return ListTile(
                  leading: CircleAvatar(child: Text(user.name[0])),
                  title: Text('${user.name} ${user.lastName}'),
                  subtitle: const Text('Usuario Registrado'),
                );
              },
            ),
    );
  }
}
