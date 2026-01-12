import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // Asegúrate de tener esta línea
import 'package:pollobraseros/lib/screens/Home_Screen.dart'; // Ojo con la ruta
import 'package:pollobraseros/firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Aquí corregimos el error de paréntesis que tenías
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const PollosBraserosApp());
}

class PollosBraserosApp extends StatelessWidget {
  const PollosBraserosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red.shade900),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      title: 'Pollos Braseros',
      home: const HomeScreen(),
    );
  }
}