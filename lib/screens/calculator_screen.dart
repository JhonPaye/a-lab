import 'package:flutter/material.dart';
import 'density_screen.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadoras'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              child: const Text('Calculadora científica'),
              onPressed: () {},
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              child: const Text('Densidad de alimentos'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DensityScreen(),
                  ),
                );
              },
            ),

          ],
        ),
      ),
    );
  }
}