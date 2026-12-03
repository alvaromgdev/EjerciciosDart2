/**
 * PRACTICE DART
 * EJERCICIO 6
 * Palíndromo
 */

import "dart:io";

void main() {

  print("Introduzca una frase:");
  String frase = stdin.readLineSync()!;

  String fraseNormalizada = frase.toLowerCase();

  fraseNormalizada = fraseNormalizada
      .replaceAll(" ", "")
      .replaceAll("-", "")
      .replaceAll(",", "")
      .replaceAll(".", "")
      .replaceAll("á", "a")
      .replaceAll("é", "e")
      .replaceAll("í", "i")
      .replaceAll("ó", "o")
      .replaceAll("ú", "u")
      .replaceAll("ü", "u");

  String fraseInvertida = fraseNormalizada.split("").reversed.join("");

  bool resultado = fraseNormalizada == fraseInvertida;

  if (resultado) {
    print("La frase '$frase' es un palíndromo");
  } else {
    print("La frase '$frase' no es un palíndromo");
  }

}