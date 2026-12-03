/**
 * PRACTICE DART
 * EJERCICIO 25
 * Ahorcado completo
 */

import "dart:io";
import "dart:math";

void main() {
  // Leer el diccionario
  File archivo = File("sowpods.txt");
  List<String> palabras = archivo.readAsLinesSync();

  // Elegir una palabra aleatoria
  Random aleatorio = Random();
  int posicion = aleatorio.nextInt(palabras.length);

  String palabra = palabras[posicion].toUpperCase();

  List<String> letrasAdivinadas = [];

  int errores = 0;
  bool acertado = false;

  while (errores < 6 && acertado == false) {
    print("Palabra: ");

    String resultado = "";

    // Mostrar el estado actual de la palabra
    for (int i = 0; i < palabra.length; i++) {
      if (letrasAdivinadas.contains(palabra[i])) {
        resultado = resultado + palabra[i];
      } else {
        resultado = resultado + "_";
      }
    }

    print(resultado);
    print("Errores restantes: ${6 - errores}");

    // Solicitar una letra
    stdout.write("Introduce una letra: ");
    String letra = stdin.readLineSync()!.toUpperCase();

    if (letra.length != 1) {
      print("Debes introducir una sola letra.");
    } else if (letrasAdivinadas.contains(letra)) {
      print("Ya habías probado esa letra.");
    } else {
      letrasAdivinadas.add(letra);

      if (palabra.contains(letra)) {
        print("¡Letra correcta!");
      } else {
        errores++;
        print("Letra incorrecta.");
      }

      // Comprobar si se ha adivinado la palabra
      resultado = "";

      for (int i = 0; i < palabra.length; i++) {
        if (letrasAdivinadas.contains(palabra[i])) {
          resultado = resultado + palabra[i];
        } else {
          resultado = resultado + "_";
        }
      }

      if (resultado == palabra) {
        acertado = true;
      }
    }
  }

  if (acertado) {
    print("¡Has ganado!");
    print("La palabra era: $palabra");
  } else {
    print("¡Has perdido!");
    print("La palabra era: $palabra");
  }
}