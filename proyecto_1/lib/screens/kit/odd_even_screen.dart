import 'dart:math';
import 'package:flutter/material.dart';

class KitOddEvenScreen extends StatefulWidget {
  const KitOddEvenScreen({super.key});

  @override
  State<KitOddEvenScreen> createState() => _KitOddEvenScreenState();
}

class _KitOddEvenScreenState extends State<KitOddEvenScreen> {
  int _userScore = 0;
  int _cpuScore = 0;
  String? _userChoice; // 'Par' o 'Impar'
  int? _userNumber;
  final Random _random = Random();

  void _playGame() {
    if (_userChoice == null || _userNumber == null) {
       ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Debes elegir Par/Impar y un número.')),
      );
      return;
    }

    final cpuNumber = _random.nextInt(6);
    final total = _userNumber! + cpuNumber;
    final isEven = total % 2 == 0;
    
    String resultMessage;
    final String evenOrOdd = isEven ? 'Par' : 'Impar';
    bool userWon = (isEven && _userChoice == 'Par') || (!isEven && _userChoice == 'Impar');

    if (userWon) {
      resultMessage = '¡Ganaste! ($total es $evenOrOdd)';
      _userScore++;
    } else {
      resultMessage = 'Perdiste. ($total es $evenOrOdd)';
      _cpuScore++;
    }

    setState(() {});

    ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(
          content: Text('Tú: $_userNumber | CPU: $cpuNumber. $resultMessage'),
        ));
  }

  void _resetGame() {
    setState(() {
      _userScore = 0;
      _cpuScore = 0;
      _userChoice = null;
      _userNumber = null;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Juego: Par o Impar'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text('Tú: $_userScore', style: Theme.of(context).textTheme.titleLarge),
                    Text('CPU: $_cpuScore', style: Theme.of(context).textTheme.titleLarge),
                  ],
                ),
              ),
            ),
            Column(
              children: [
                const Text('1. Elige tu bando:'),
                const SizedBox(height: 8),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'Par', label: Text('Par'), icon: Icon(Icons.looks_two)),
                    ButtonSegment(value: 'Impar', label: Text('Impar'), icon: Icon(Icons.looks_one)),
                  ],
                  selected: _userChoice == null ? {} : {_userChoice!},
                  onSelectionChanged: (newSelection) {
                    setState(() {
                      _userChoice = newSelection.first;
                    });
                  },
                  // --- CAMBIO AÑADIDO ---
                  // Permite que el botón no tenga ninguna opción seleccionada al inicio.
                  emptySelectionAllowed: true, 
                  // Opcional: Asegura que solo se pueda seleccionar uno.
                  multiSelectionEnabled: false,
                ),
                const SizedBox(height: 24),
                const Text('2. Elige tu número:'),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  alignment: WrapAlignment.center,
                  children: List.generate(6, (index) {
                    return ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _userNumber = index;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _userNumber == index ? Theme.of(context).colorScheme.primary : null,
                        foregroundColor: _userNumber == index ? Theme.of(context).colorScheme.onPrimary : null,
                      ),
                      child: Text('$index'),
                    );
                  }),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                 ElevatedButton(
                  onPressed: _playGame,
                  style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                  child: const Text('¡Jugar!'),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: _resetGame,
                  child: const Text('Reiniciar Marcador'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}