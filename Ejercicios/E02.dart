/**
 * PRACTICE DART
 * EJERCICIO 2
 * Número par o impar
 */

import "../common.dart";

void main() {

  int numero = inputInt("Introduzca un número entero:");

  if (numero % 2 == 0) {
    print("El número $numero es par");
  } else {
    print("El número $numero es impar");
  }
}