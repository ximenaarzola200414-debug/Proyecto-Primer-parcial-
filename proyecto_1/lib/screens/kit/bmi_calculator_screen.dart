import 'package:flutter/material.dart';

class KitBMICalculatorScreen extends StatefulWidget {
  const KitBMICalculatorScreen({super.key});

  @override
  State<KitBMICalculatorScreen> createState() => _KitBMICalculatorScreenState();
}

class _KitBMICalculatorScreenState extends State<KitBMICalculatorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  void _calculateBMI() {
    if (_formKey.currentState!.validate()) {
      final double height = double.parse(_heightController.text);
      final double weight = double.parse(_weightController.text);
      final double bmi = weight / (height * height);

      String category;
      if (bmi < 18.5) {
        category = 'Bajo peso';
      } else if (bmi < 25) {
        category = 'Normal';
      } else if (bmi < 30) {
        category = 'Sobrepeso';
      } else {
        category = 'Obesidad';
      }

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Tu IMC es ${bmi.toStringAsFixed(1)}. Categoría: $category'),
      ));
    }
  }

  void _clearForm() {
    _formKey.currentState!.reset();
    _heightController.clear();
    _weightController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de IMC'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _heightController,
                decoration: const InputDecoration(labelText: 'Estatura (metros)', hintText: 'Ej: 1.75', border: OutlineInputBorder()),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty || double.tryParse(value) == null || double.parse(value) <= 0) {
                    return 'Ingresa una estatura válida.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _weightController,
                decoration: const InputDecoration(labelText: 'Peso (kg)', hintText: 'Ej: 70.5', border: OutlineInputBorder()),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                 validator: (value) {
                  if (value == null || value.isEmpty || double.tryParse(value) == null || double.parse(value) <= 0) {
                    return 'Ingresa un peso válido.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _calculateBMI,
                child: const Text('Calcular'),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: _clearForm,
                child: const Text('Limpiar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}