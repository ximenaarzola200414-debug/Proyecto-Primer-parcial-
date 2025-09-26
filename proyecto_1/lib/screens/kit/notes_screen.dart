import 'package:flutter/material.dart';

class KitNotesScreen extends StatefulWidget {
  const KitNotesScreen({super.key});

  @override
  State<KitNotesScreen> createState() => _KitNotesScreenState();
}

class _KitNotesScreenState extends State<KitNotesScreen> {
  final List<String> _notes = [];
  final _noteController = TextEditingController();

  void _addNote() {
    if (_noteController.text.isNotEmpty) {
      setState(() {
        _notes.add(_noteController.text);
      });
      _noteController.clear();
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nota agregada.')),
      );
    }
  }
  
  void _showAddNoteDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Nueva Nota'),
          content: TextField(
            controller: _noteController,
            autofocus: true,
            decoration: const InputDecoration(hintText: 'Escribe tu nota aquí'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: _addNote,
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  void _clearAllNotes() {
    setState(() {
      _notes.clear();
    });
     ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Todas las notas han sido borradas.')),
      );
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notas Rápidas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: _notes.isEmpty ? null : _clearAllNotes,
            tooltip: 'Borrar todo',
          ),
        ],
      ),
      body: _notes.isEmpty
          ? const Center(child: Text('No tienes notas. ¡Añade una!'))
          : ListView.builder(
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.notes),
                  title: Text(_notes[index]),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddNoteDialog,
        tooltip: 'Añadir Nota',
        child: const Icon(Icons.add),
      ),
    );
  }
}