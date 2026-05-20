import 'package:flutter/material.dart';
import 'pages/tela_home.dart';

void main() {
  runApp(const MyApp());
}

// Ponto de entrada do app — configura o tema global com ThemeData
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meu App de Ícones',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const TelaHome(),
    );
  }
}
