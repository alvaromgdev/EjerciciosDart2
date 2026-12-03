/**
 * PRACTICE DART
 * EJERCICIO 21
 * Adivinar el número del usuario
 */

import "../common.dart";

void main() {
  int minimo = 0;
  int maximo = 100;
  int intentos = 0;
  bool acertado = false;

  print("Piensa un número entre 0 y 100.");

  while (acertado == false) {
    int numero = (minimo + maximo) ~/ 2;

    intentos++;

    print("¿Tu número es $numero?");
    print("1. Es demasiado alto");
    print("2. Es demasiado bajo");
    print("3. Es correcto");

    int respuesta = menu("Elige una opción:", 1, 3);

    if (respuesta == 1) {
      maximo = numero - 1;
    } else if (respuesta == 2) {
      minimo = numero + 1;
    } else {
      acertado = true;
    }

    if (minimo > maximo && acertado == false) {
      print("Las respuestas no son coherentes.");
      break;
    }
  }

  if (acertado) {
    print("¡He acertado en $intentos intentos!");
  }
}