/**
 * PRACTICE DART
 * EJERCICIO 4
 * Divisores de un número
 */

import "../common.dart";

void main() {

  int numero = inputInt("Introduzca un número entero:");

  print("Divisores de $numero:");

  for (int i = 1; i <= numero; i++) {
    if (numero % i == 0) {
      print(i);
    }
  }
}