import 'package:flutter/material.dart';
import 'result_view.dart';
import '../controllers/serie_controller.dart';

class PaginaView extends StatefulWidget {
  const PaginaView({super.key});

  @override
  State<StatefulWidget> createState() => _PaginaViewState();
}

class _PaginaViewState extends State<PaginaView> {
  final TextEditingController _controller = TextEditingController();
  final SerieController _serieController = SerieController();

  void _verificar() {
    String error = _serieController.validarEntrada(_controller.text);
    if (error.isNotEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text('Error'),
          content: Text(error),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('OK'),
            ),
          ],
        ),
      );
    } else {
      int n = int.parse(_controller.text);
      double suma = _serieController.obtenerSuma(n);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultView(suma: suma),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Prueba')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           Text('Ingresa el numero de terminos a sumar:'),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),
           SizedBox(height: 20),
            ElevatedButton(
              onPressed: _verificar,
              child: Text('Calcular suma'),
            ),
          ],
        ),
      ),
    );
  }
}
