/**
 * PRACTICE DART
 * EJERCICIO 23
 * Palabra aleatoria
 */

import "dart:io";
import "dart:math";

void main() {
  File archivo = File("sowpods.txt");

  // Leer todas las palabras del archivo
  List<String> palabras = archivo.readAsLinesSync();

  // Elegir una palabra aleatoria
  Random aleatorio = Random();

  int posicion = aleatorio.nextInt(palabras.length);

  String palabra = palabras[posicion];

  print("Palabra elegida: $palabra");
}