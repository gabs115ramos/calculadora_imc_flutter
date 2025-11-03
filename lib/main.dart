import 'package:flutter/material.dart';

void main() {
  runApp(const BMICalculatorApp());
}

class BMICalculatorApp extends StatelessWidget {
  const BMICalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de IMC',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const BMICalculatorPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BMICalculatorPage extends StatefulWidget {
  const BMICalculatorPage({super.key});

  @override
  State<BMICalculatorPage> createState() => _BMICalculatorPageState();
}

class _BMICalculatorPageState extends State<BMICalculatorPage> {
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  String _resultText = "";
  String _classificationText = "";
  Color _classificationColor = Colors.black;

  void _clearFields() {
    setState(() {
      _heightController.clear();
      _weightController.clear();
      _resultText = "";
      _classificationText = "";
      _classificationColor = Colors.black;
    });
  }

  void _calculateBMI() {
    final String heightText = _heightController.text.replaceAll(',', '.');
    final String weightText = _weightController.text.replaceAll(',', '.');

    final double? height = double.tryParse(heightText);
    final double? weight = double.tryParse(weightText);

    if (height == null || height <= 0 || weight == null || weight <= 0) {
      setState(() {
        _resultText = "Valores inválidos!";
        _classificationText = "Por favor, insira peso e altura.";
        _classificationColor = Colors.red;
      });
      return;
    }

    final double bmi = weight / (height * height);

    String classification = "";
    Color newColor = Colors.black;

    if (bmi < 18.5) {
      classification = "Abaixo do peso";
      newColor = Colors.orange;
    } else if (bmi < 24.9) {
      classification = "Peso ideal";
      newColor = Colors.green;
    } else if (bmi < 29.9) {
      classification = "Levemente acima do peso (Sobrepeso)";
      newColor = Colors.yellow.shade800;
    } else if (bmi < 34.9) {
      classification = "Obesidade grau I";
      newColor = Colors.red.shade700;
    } else if (bmi < 39.9) {
      classification = "Obesidade grau II (severa)";
      newColor = Colors.red.shade800;
    } else {
      classification = "Obesidade grau III (mórbida)";
      newColor = Colors.red.shade900;
    }

    setState(() {
      _resultText = "Seu IMC: ${bmi.toStringAsFixed(2)}";
      _classificationText = classification;
      _classificationColor = newColor;
    });
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de IMC'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _clearFields,
            tooltip: 'Limpar campos',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _weightController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Peso (kg)',
                  hintText: 'Ex: 70,5',
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _heightController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'Altura (m)',
                  hintText: 'Ex: 1,75',
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _calculateBMI,
                child: const Text('Calcular'),
              ),
              const SizedBox(height: 30),

              Text(
                _resultText,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),

              Text(
                _classificationText,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: _classificationColor,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}