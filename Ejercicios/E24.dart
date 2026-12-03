/**
 * PRACTICE DART
 * EJERCICIO 24
 * Ahorcado - lógica básica
 */

import "dart:io";

void main() {
  String palabra = "EVAPORATE";

  List<String> letrasAdivinadas = [];

  bool acertado = false;

  while (acertado == false) {
    print("Introduce una letra:");
    String letra = stdin.readLineSync()!.toUpperCase();

    if (letra.length != 1) {
      print("Debes introducir una sola letra.");
    } else if (letrasAdivinadas.contains(letra)) {
      print("Ya habías probado esa letra.");
    } else {
      letrasAdivinadas.add(letra);

      String resultado = "";

      // Mostrar las letras acertadas y guiones
      for (int i = 0; i < palabra.length; i++) {
        if (letrasAdivinadas.contains(palabra[i])) {
          resultado = resultado + palabra[i];
        } else {
          resultado = resultado + "_";
        }
      }

      print(resultado);

      if (resultado == palabra) {
        acertado = true;
        print("¡Has adivinado la palabra!");
      }
    }
  }
}