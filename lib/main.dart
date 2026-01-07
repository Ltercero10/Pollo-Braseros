import 'package:flutter/material.dart';

void main() {
  runApp(const PollosBraserosApp());
}

class PollosBraserosApp extends StatelessWidget {
  const PollosBraserosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        // Usamos un color semilla rojo para la identidad del negocio
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red.shade900,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      title: 'Pollos Braseros',
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  //Mostrar opciones rapidas

  void _ViewOptionsD (BuildContext context, String tortillaF){
    showModalBottomSheet(context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),

        builder: (context){
      return Padding(
       padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Otra cantidad de $tortillaF',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

          const SizedBox(height: 20),

          Wrap(
          spacing: 12.0,
          runSpacing: 12.0,
          alignment:  WrapAlignment.center,
          children: [
            _ViewOptionsTF(context, '35'),
            _ViewOptionsTF(context, '70'),
            _ViewOptionsTF(context, '105'),
            _ViewOptionsTF(context, '140'),
            ],
          ),
          const SizedBox(height: 20.0),

          TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Otra cantidad:',
              prefixText: 'L.',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              )
            ),
            onSubmitted: (value){
            Navigator.pop(context);
            print("$value $tortillaF");
            },

          ),
          const SizedBox(height: 20.0),
        ],
        ),

    );


    },
    );
  }



  void _ViewOptions (BuildContext context, String product){
    showModalBottomSheet(context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        builder: (context){
      return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Otra Cantidad de $product',
                style: const TextStyle(fontSize: 20, fontWeight:  FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12.0,
                runSpacing: 12.0,
                alignment: WrapAlignment.center,
              children: [
                _ViewOptionsAmount(context, '10'),
                _ViewOptionsAmount(context, '15'),
                _ViewOptionsAmount(context, '20'),
                _ViewOptionsAmount(context, '40'),
                _ViewOptionsAmount(context, '50'),
                _ViewOptionsAmount(context, '100'),
              ],
              ),
              const SizedBox(height: 20),

              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Otro monto:',
                  prefixText: 'L.',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onSubmitted: (value){
                  Navigator.pop(context);
                  print("$value $product");
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
      );
        },
    );
  }
  Widget _ViewOptionsTF(BuildContext context, String Tamount){
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
      ),
      onPressed: (){
        Navigator.pop(context);
        print("Venta rapida de: L. $Tamount");
      },
      child: Text('L. $Tamount', style: const TextStyle(fontSize: 16)),
    );
  }
  
  Widget _ViewOptionsAmount(BuildContext context, String amount){
    return ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.redAccent,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
        ),
        onPressed: (){
          Navigator.pop(context);
          print("Venta rapida de: L. $amount");
        }, 
        child: Text('L. $amount', style: const TextStyle(fontSize: 16)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VENTA RÁPIDA'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        // GridView es mejor que Row/Column para listas de elementos repetitivos
        child: GridView.count(
          crossAxisCount: 2, // 2 columnas
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            MenuButton(
              title: 'Tortillas',
              icon: Icons.flatware,
              color: Colors.orange.shade100,
              onPressed: () => _ViewOptions(context, 'Tortillas'),
            ),
            MenuButton(
              title: 'Tortillas Fritas',
              icon: Icons.restaurant,
              color: Colors.orange.shade300,
              onPressed: () => _ViewOptionsD(context, 'Tortillas Fritas')
            ),
            MenuButton(
              title: 'Pollo Entero',
              icon: Icons.kebab_dining,
              color: Colors.red.shade100,
              onPressed: () => print("Venta: Pollo Entero"),
            ),
            MenuButton(
              title: 'Medio Pollo',
              icon: Icons.lunch_dining,
              color: Colors.red.shade50,
              onPressed: () => print("Venta: Medio Pollo"),
            ),
          ],
        ),
      ),
    );
  }
}

// ESTE ES EL WIDGET PROFESIONAL REUTILIZABLE
class MenuButton extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const MenuButton({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      borderRadius: BorderRadius.circular(20),
      color: color,
      child: InkWell( // Proporciona el efecto visual de "toque" (ripple)
        borderRadius: BorderRadius.circular(20),
        onTap: onPressed,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.black87),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}