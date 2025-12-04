import 'package:flutter/material.dart';
import 'package:notas_electronica/pantallaInicio.dart';
import 'package:notas_electronica/pantallaProyecto.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/':(context) => const PantallaInicio(),
        '/pantallaProyecto':(context) => const PantallaProyecto(),
        '/detalle': (context) => const Placeholder(), 

      },
    );
  }
}
