import 'package:flutter/material.dart';

class CierreCajaScreen extends StatelessWidget {
  final List<double> ventas;
  const CierreCajaScreen({super.key, required this.ventas});

  @override
  Widget build(BuildContext context) {
    double totalFinal = ventas.fold(0, (sum, item) => sum + item);

    return Scaffold(
      appBar: AppBar(title: const Text('Cierre de Caja')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Card(
              color: Colors.red.shade50,
              child: ListTile(
                leading: const Icon(Icons.summarize, color: Colors.red),
                title: const Text('Resumen del Día'),
                subtitle: Text('Ventas realizadas: ${ventas.length}'),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(30),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.green, width: 2),
              ),
              child: Column(
                children: [
                  const Text("DINERO TOTAL EN CAJA", style: TextStyle(fontSize: 16)),
                  Text("L. ${totalFinal.toStringAsFixed(2)}",
                      style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.green)),
                ],
              ),
            ),
            const Spacer(),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade900,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 60),
              ),
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.lock),
              label: const Text("VOLVER A VENTAS"),
            )
          ],
        ),
      ),
    );
  }
}