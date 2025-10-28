class SerieModel {

  double calcularSuma(int n) {
    int suma = 0;
    
    for (int i = 0; i < n; i++) {
      if (i % 2 == 0) {
        suma += 1 + (i ~/ 2) * 2;
      } else {
        suma += 5 + (i ~/ 2) * 2;
      }
    }
    return suma.toDouble();
  }
}
