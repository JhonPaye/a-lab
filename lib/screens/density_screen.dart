import 'package:flutter/material.dart';
import '../calculators/choi_okos_density.dart';

class DensityScreen extends StatefulWidget {
  const DensityScreen({super.key});

  @override
  State<DensityScreen> createState() => _DensityScreenState();
}

class _DensityScreenState extends State<DensityScreen> {

  final tempController = TextEditingController();
  final proteinController = TextEditingController();
  final fatController = TextEditingController();
  final carbController = TextEditingController();
  final fiberController = TextEditingController();
  final ashController = TextEditingController();
  final waterController = TextEditingController();

  double? resultado;

  void calcular() {

    double T = double.parse(tempController.text);

    double protein = double.parse(proteinController.text);
    double fat = double.parse(fatController.text);
    double carb = double.parse(carbController.text);
    double fiber = double.parse(fiberController.text);
    double ash = double.parse(ashController.text);
    double water = double.parse(waterController.text);

    double rho = ChoiOkosDensity.calcular(
      T,
      protein,
      fat,
      carb,
      fiber,
      ash,
      water,
    );

    setState(() {
      resultado = rho;
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Densidad (Choi-Okos)"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: tempController,
              decoration: const InputDecoration(labelText: "Temperatura °C"),
            ),

            TextField(
              controller: proteinController,
              decoration: const InputDecoration(labelText: "Proteína"),
            ),

            TextField(
              controller: fatController,
              decoration: const InputDecoration(labelText: "Grasa"),
            ),

            TextField(
              controller: carbController,
              decoration: const InputDecoration(labelText: "Carbohidratos"),
            ),

            TextField(
              controller: fiberController,
              decoration: const InputDecoration(labelText: "Fibra"),
            ),

            TextField(
              controller: ashController,
              decoration: const InputDecoration(labelText: "Cenizas"),
            ),

            TextField(
              controller: waterController,
              decoration: const InputDecoration(labelText: "Agua"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcular,
              child: const Text("Calcular densidad"),
            ),

            const SizedBox(height: 20),

            if (resultado != null)
              Text(
                "Densidad = ${resultado!.toStringAsFixed(2)} kg/m³",
                style: const TextStyle(fontSize: 20),
              )

          ],
        ),
      ),
    );
  }
}