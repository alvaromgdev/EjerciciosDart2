/**
 * PRACTICE DART
 * EJERCICIO 10
 * Número secreto
 */

import '../common.dart';

/**
 * Función que comprueba si un número es primo
 *
 * Recibe un parámetro entero (n)
 * Devuelve true si es primo y false en caso contrario
 */
bool esPrimo(int n) {
  if (n <= 0) {
    throw ArgumentError("El número debe ser positivo");
  }

  // El número 1 no es primo
  if (n == 1) {
    return false;
  }

  // Comprobamos si tiene algún divisor distinto de 1 y de sí mismo
  for (int divisor = 2; divisor < n; divisor++) {
    if (n % divisor == 0) {
      return false;
    }
  }

  return true;
}

void main() {
  int numero = inputPositiveInt("Introduzca un número positivo:");
  bool numeroEsPrimo = esPrimo(numero);

  if (numeroEsPrimo) {
    print("El número $numero es primo");
  } else {
    print("El número $numero no es primo");
  }
}