/**
 * PRACTICE DART
 * EJERCICIO 12
 * Secuencia de Fibonacci
 */

import "../common.dart";

// Función que genera los números de Fibonacci
List<int> fibonacciNumbers(int cantidad) {

  List<int> fibList = [0, 1];

  for (int i = 2; i < cantidad; i++) {
    fibList.add(fibList[i - 1] + fibList[i - 2]);
  }

  return fibList.sublist(0, cantidad);
}

void main() {

  int cantidad = inputPositiveInt("¿Cuántos números de Fibonacci desea generar?");

  List<int> resultado = fibonacciNumbers(cantidad);

  print(resultado);
}