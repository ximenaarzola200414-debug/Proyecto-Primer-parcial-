import 'dart:math';
import 'package:flutter/material.dart';

class Practice5ScreenRPS extends StatefulWidget {
  const Practice5ScreenRPS({super.key});

  @override
  State<Practice5ScreenRPS> createState() => _Practice5ScreenRPSState();
}

class _Practice5ScreenRPSState extends State<Practice5ScreenRPS> {
  int _userScore = 0;
  int _cpuScore = 0;
  String _userChoice = '?';
  String _cpuChoice = '?';
  final Random _random = Random();

  void _play(String userChoice) {
    final choices = ['Piedra', 'Papel', 'Tijera'];
    final cpuChoice = choices[_random.nextInt(3)];
    String result;

    if (userChoice == cpuChoice) {
      result = '¡Empate!';
    } else if ((userChoice == 'Piedra' && cpuChoice == 'Tijera') ||
        (userChoice == 'Papel' && cpuChoice == 'Piedra') ||
        (userChoice == 'Tijera' && cpuChoice == 'Papel')) {
      result = '¡Ganaste!';
      _userScore++;
    } else {
      result = 'Perdiste.';
      _cpuScore++;
    }

    setState(() {
      _userChoice = userChoice;
      _cpuChoice = cpuChoice;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(result)));
  }

  void _resetGame() {
    setState(() {
      _userScore = 0;
      _cpuScore = 0;
      _userChoice = '?';
      _cpuChoice = '?';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Práctica 5: Piedra, Papel, Tijera'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text('Tú', style: Theme.of(context).textTheme.titleLarge),
                        Text('$_userScore', style: Theme.of(context).textTheme.headlineMedium),
                      ],
                    ),
                    Column(
                      children: [
                        Text('CPU', style: Theme.of(context).textTheme.titleLarge),
                        Text('$_cpuScore', style: Theme.of(context).textTheme.headlineMedium),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _ChoiceDisplay(label: 'Tu elección', choice: _userChoice),
                _ChoiceDisplay(label: 'CPU', choice: _cpuChoice),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Elige tu jugada:', textAlign: TextAlign.center, style: TextStyle(fontSize: 18)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _GameButton(icon: '✊', label: 'Piedra', onPressed: () => _play('Piedra')),
                _GameButton(icon: '✋', label: 'Papel', onPressed: () => _play('Papel')),
                _GameButton(icon: '✌️', label: 'Tijera', onPressed: () => _play('Tijera')),
              ],
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              icon: const Icon(Icons.refresh),
              label: const Text('Reiniciar Juego'),
              onPressed: _resetGame,
            ),
          ],
        ),
      ),
    );
  }
}

class _ChoiceDisplay extends StatelessWidget {
  final String label;
  final String choice;
  const _ChoiceDisplay({required this.label, required this.choice});

  String getEmoji(String choice) {
    switch (choice) {
      case 'Piedra': return '✊';
      case 'Papel': return '✋';
      case 'Tijera': return '✌️';
      default: return '❔';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(getEmoji(choice), style: const TextStyle(fontSize: 48)),
      ],
    );
  }
}

class _GameButton extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onPressed;

  const _GameButton({required this.icon, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Column(
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          Text(label),
        ],
      ),
    );
  }
}
