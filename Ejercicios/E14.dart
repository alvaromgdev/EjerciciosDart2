/**
 * PRACTICE DART
 * EJERCICIO 14
 * Invertir orden de palabras
 */

import 'dart:io';

String invertirPalabras(String frase) {
  List<String> palabras = frase.split(" ");

  List<String> palabrasInvertidas = palabras.reversed.toList();

  String resultado = palabrasInvertidas.join(" ");

  return resultado;
}

void main() {
  print("Introduzca una frase:");
  String frase = stdin.readLineSync()!;

  String palabrasInvertidas = invertirPalabras(frase);

  print("Palabras invertidas: $palabrasInvertidas");

}