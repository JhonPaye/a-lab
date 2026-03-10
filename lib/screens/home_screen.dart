import 'package:flutter/material.dart';
import 'calculator_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('A-Lab'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              'A-Lab',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            const Text(
              'Laboratory Tools',
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 40),

           ElevatedButton.icon(
              icon: const Icon(Icons.science),
              label: const Text('Registrar muestra'),
              onPressed: () {},
            ),

            const SizedBox(height: 10),

            ElevatedButton.icon(
              icon: const Icon(Icons.calculate),
              label: const Text('Calculadoras'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CalculatorScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 10),

            ElevatedButton.icon(
              icon: const Icon(Icons.timer),
              label: const Text('Temporizador'),
              onPressed: () {},
            ),

          ],
        ),
      ),
    );
  }
}