import 'package:flutter/material.dart';
import '../models/sale_product.dart';
import '../widgets/menu_button.dart';
import '../screens/Cierre_Caja.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<SaleProducts> _currentOrder = [];
  final List<double> _ventasDelDia = [];

  double get _total => _currentOrder.fold(0, (sum, item) => sum + item.price);

  void _addToOrder(String product, double amount) {
    setState(() {
      _currentOrder.add(SaleProducts(name: product, price: amount));
    });
  }

  void _registrarVentaFinalizada() {
    setState(() {
      _ventasDelDia.add(_total);
      _currentOrder.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Venta Realizada'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _showOptions(BuildContext context, String product, List<String> quickAmounts) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              top: 20, left: 20, right: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Cantidad para: $product', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: quickAmounts.map((amount) => ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
                  onPressed: () {
                    _addToOrder(product, double.parse(amount));
                    Navigator.pop(context);
                  },
                  child: Text('L. $amount'),
                )).toList(),
              ),
              const SizedBox(height: 20),
              TextField(
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Otro monto:',
                  prefixText: 'L. ',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
                onSubmitted: (value) {
                  if (value.isNotEmpty) {
                    _addToOrder(product, double.tryParse(value) ?? 0);
                    Navigator.pop(context);
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('POLLOS BRASEROS POS'), centerTitle: true),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.red.shade900),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.restaurant, color: Colors.white, size: 40),
                  SizedBox(height: 10),
                  Text('Pollos Braseros', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('Administración', style: TextStyle(color: Colors.white70, fontSize: 14)),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.point_of_sale),
              title: const Text('Crear Pedido'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.account_balance_wallet),
              title: const Text('Cierre de Caja'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CierreCajaScreen(ventas: _ventasDelDia)),
                );
              },
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: GridView.count(
              padding: const EdgeInsets.all(16),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                MenuButton(
                  title: 'Tortillas',
                  icon: Icons.flatware,
                  color: Colors.orange.shade100,
                  onPressed: () => _showOptions(context, 'Tortillas', ['10', '15', '20', '40', '50', '100']),
                ),
                MenuButton(
                  title: 'Tortillas Fritas',
                  icon: Icons.restaurant,
                  color: Colors.orange.shade300,
                  onPressed: () => _showOptions(context, 'Tortillas Fritas', ['35', '70', '105', '140']),
                ),
                MenuButton(
                  title: 'Pollo Entero',
                  icon: Icons.kebab_dining,
                  color: Colors.red.shade100,
                  onPressed: () => _showOptions(context, 'Pollo Entero', ['200', '250', '300']),
                ),
                MenuButton(
                  title: 'Medio Pollo',
                  icon: Icons.lunch_dining,
                  color: Colors.red.shade50,
                  onPressed: () => _showOptions(context, 'Medio Pollo', ['100', '125', '150']),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(width: 48),
                    const Text("PEDIDO ACTUAL", style: TextStyle(fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.delete_sweep, color: Colors.red),
                      onPressed: () => setState(() => _currentOrder.clear()),
                    ),
                  ],
                ),
                const Divider(),
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    itemCount: _currentOrder.length,
                    itemBuilder: (context, index) {
                      final item = _currentOrder[index];
                      return ListTile(
                        dense: true,
                        title: Text(item.name),
                        trailing: Text('L. ${item.price.toStringAsFixed(2)}'),
                      );
                    },
                  ),
                ),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("TOTAL:", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    Text("L. ${_total.toStringAsFixed(2)}",
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green)),
                  ],
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: _total == 0 ? null : _registrarVentaFinalizada,
                  child: const Text("REGISTRAR VENTA", style: TextStyle(color: Colors.white, fontSize: 18)),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}