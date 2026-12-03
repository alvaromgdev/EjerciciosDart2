/**
 * PRACTICE DART
 * EJERCICIO 19
 * Gestionar una jugada
 */

import "../common.dart";

bool realizarJugada(List<List<int>> tablero, int jugador) {
  int fila = inputInt("Introduzca la fila (1-3): ");
  int columna = inputInt("Introduzca la columna (1-3): ");

  // Comprobar que la posición está dentro del tablero
  if (fila < 1 || fila > 3 || columna < 1 || columna > 3) {
    print("Posición no válida.");
    return false;
  }

  // Convertir las posiciones a índices de la lista
  fila = fila - 1;
  columna = columna - 1;

  // Comprobar que la casilla está vacía
  if (tablero[fila][columna] != 0) {
    print("Esa casilla ya está ocupada.");
    return false;
  }

  // Colocar la ficha del jugador
  tablero[fila][columna] = jugador;

  return true;
}

void main() {
  List<List<int>> tablero = [
    [0, 0, 0],
    [0, 0, 0],
    [0, 0, 0]
  ];

  bool jugadaCorrecta = realizarJugada(tablero, 1);

  if (jugadaCorrecta) {
    print(tablero);
  }
}