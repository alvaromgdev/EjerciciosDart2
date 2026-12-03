/**
 * PRACTICE DART
 * EJERCICIO 17
 * Dibujar un tablero
 */

import "../common.dart";

void main() {
  int tamano = inputPositiveInt("¿Qué tamaño tendrá el tablero? ");

  // Dibujar cada fila del tablero
  for (int i = 0; i < tamano; i++) {
    print(" ---" * tamano);

    // Dibujar los espacios de la fila
    String fila = "";

    for (int j = 0; j < tamano; j++) {
      fila = fila + "|   ";
    }

    fila = fila + "|";
    print(fila);
  }

  // Dibujar la última línea horizontal
  print(" ---" * tamano);
}