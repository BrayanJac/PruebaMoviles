import 'package:flutter/material.dart';

class ResultView extends StatelessWidget {
  final double suma;

  const ResultView({super.key, required this.suma});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Resultado')),
      body: Center(
        child: Text(
          'La suma de es: $suma',
          style: TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
