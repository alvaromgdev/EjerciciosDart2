/**
 * PRACTICE DART
 * EJERCICIO 20
 * Juego completo de Tres en Raya
 */

import "../common.dart";

// Dibujar el tablero
void dibujarTablero(List<List<int>> tablero) {
  print("-------------");

  for (int i = 0; i < 3; i++) {
    String fila = "|";

    for (int j = 0; j < 3; j++) {
      if (tablero[i][j] == 1) {
        fila = fila + " X |";
      } else if (tablero[i][j] == 2) {
        fila = fila + " O |";
      } else {
        fila = fila + "   |";
      }
    }

    print(fila);
    print("-------------");
  }
}

// Comprobar si hay un ganador
int comprobarGanador(List<List<int>> tablero) {

  // Comprobar filas
  for (int i = 0; i < 3; i++) {
    if (tablero[i][0] != 0 &&
        tablero[i][0] == tablero[i][1] &&
        tablero[i][1] == tablero[i][2]) {
      return tablero[i][0];
    }
  }

  // Comprobar columnas
  for (int i = 0; i < 3; i++) {
    if (tablero[0][i] != 0 &&
        tablero[0][i] == tablero[1][i] &&
        tablero[1][i] == tablero[2][i]) {
      return tablero[0][i];
    }
  }

  // Comprobar diagonal principal
  if (tablero[0][0] != 0 &&
      tablero[0][0] == tablero[1][1] &&
      tablero[1][1] == tablero[2][2]) {
    return tablero[0][0];
  }

  // Comprobar diagonal secundaria
  if (tablero[0][2] != 0 &&
      tablero[0][2] == tablero[1][1] &&
      tablero[1][1] == tablero[2][0]) {
    return tablero[0][2];
  }

  return 0;
}

// Realizar una jugada
bool realizarJugada(List<List<int>> tablero, int jugador) {
  int fila = inputInt("Introduzca la fila (1-3): ");
  int columna = inputInt("Introduzca la columna (1-3): ");

  if (fila < 1 || fila > 3 || columna < 1 || columna > 3) {
    print("Posición no válida.");
    return false;
  }

  fila = fila - 1;
  columna = columna - 1;

  if (tablero[fila][columna] != 0) {
    print("La casilla está ocupada.");
    return false;
  }

  tablero[fila][columna] = jugador;

  return true;
}

// Comprobar si quedan casillas vacías
bool quedanCasillas(List<List<int>> tablero) {
  for (int i = 0; i < 3; i++) {
    for (int j = 0; j < 3; j++) {
      if (tablero[i][j] == 0) {
        return true;
      }
    }
  }

  return false;
}

void main() {
  List<List<int>> tablero = [
    [0, 0, 0],
    [0, 0, 0],
    [0, 0, 0]
  ];

  int jugador = 1;
  int ganador = 0;

  // Mostrar el tablero inicial
  dibujarTablero(tablero);

  // Continuar mientras no haya ganador y queden casillas
  while (ganador == 0 && quedanCasillas(tablero)) {

    print("Turno del jugador $jugador");

    bool jugadaCorrecta = realizarJugada(tablero, jugador);

    // Solo cambiar de jugador si la jugada es válida
    if (jugadaCorrecta) {
      dibujarTablero(tablero);

      ganador = comprobarGanador(tablero);

      if (ganador == 0) {
        if (jugador == 1) {
          jugador = 2;
        } else {
          jugador = 1;
        }
      }
    }
  }

  // Mostrar el resultado final
  if (ganador != 0) {
    print("¡Ha ganado el jugador $ganador!");
  } else {
    print("¡Empate! No quedan casillas.");
  }
}