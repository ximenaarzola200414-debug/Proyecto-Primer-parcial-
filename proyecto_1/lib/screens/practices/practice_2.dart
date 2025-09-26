import 'package:flutter/material.dart';

class Practice2Screen extends StatefulWidget {
  const Practice2Screen({super.key});

  @override
  State<Practice2Screen> createState() => _Practice2ScreenState();
}

class _Practice2ScreenState extends State<Practice2Screen> {
  final List<String> _messages = [];

  void _addOne() {
    if (_messages.length < 10) {
      setState(() {
        _messages.add('Hola Mundo #${_messages.length + 1}');
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Máximo de 10 mensajes alcanzado.')),
      );
    }
  }

  void _addTen() {
     if (_messages.length < 10) {
        setState(() {
            int remaining = 10 - _messages.length;
            for (int i = 0; i < remaining; i++) {
                 _messages.add('Hola Mundo #${_messages.length + 1}');
            }
        });
     } else {
       ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Máximo de 10 mensajes alcanzado.')),
      );
     }
  }

  void _clearAll() {
    setState(() {
      _messages.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Práctica 2: Hola Mundo Botones'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: _clearAll,
            tooltip: 'Limpiar todo',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? const Center(child: Text('No hay mensajes.'))
                : ListView.builder(
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: CircleAvatar(child: Text('${index + 1}')),
                        title: Text(_messages[index]),
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: _addOne,
                  child: const Text('Imprimir 1'),
                ),
                ElevatedButton(
                  onPressed: _addTen,
                  child: const Text('Imprimir 10'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}