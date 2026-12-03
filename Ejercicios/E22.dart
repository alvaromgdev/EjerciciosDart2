/**
 * PRACTICE DART
 * EJERCICIO 22
 * Mayor de tres números
 */

import "../common.dart";

int mayorDeTres(int a, int b, int c) {
  int mayor = a;

  if (b > mayor) {
    mayor = b;
  }

  if (c > mayor) {
    mayor = c;
  }

  return mayor;
}

void main() {
  int numero1 = inputInt("Introduzca el primer número: ");
  int numero2 = inputInt("Introduzca el segundo número: ");
  int numero3 = inputInt("Introduzca el tercer número: ");

  int resultado = mayorDeTres(numero1, numero2, numero3);

  print("El mayor número es $resultado");
}