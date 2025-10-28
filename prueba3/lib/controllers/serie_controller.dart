import '../models/serie_model.dart';

class SerieController {
  final SerieModel modelo = SerieModel();

  double obtenerSuma(int n) {
    return modelo.calcularSuma(n);
  }

  String validarEntrada(String valor) {
    if (valor.isEmpty) {
      return 'El campo no puede estar vacio';
    }

    int? numero = int.tryParse(valor);
    if (numero == null) {
      return 'El campo debe ser un número valido';
    }

    if (numero <= 0) {
      return 'El numero debe ser mayor a 0';
    }

    return '';
  }
}
