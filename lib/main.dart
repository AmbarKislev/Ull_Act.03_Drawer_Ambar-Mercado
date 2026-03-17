import 'package:flutter/material.dart';
import 'LasPaginas/inicio.dart';
import 'LasPaginas/carta.dart';
import 'LasPaginas/ofertas.dart';
import 'LasPaginas/ubicacion.dart';

void main() => runApp(const EntreMigasApp());

class EntreMigasApp extends StatelessWidget {
  const EntreMigasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Entre Migas',
      initialRoute: '/',
      routes: {
        '/': (context) => const InicioPage(),
        '/carta': (context) => const CartaPage(),
        '/ofertas': (context) => const OfertasPage(), 
        '/ubicacion': (context) => const UbicacionPage(),
      },
    );
  }
}