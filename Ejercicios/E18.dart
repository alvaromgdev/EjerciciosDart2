/**
 * PRACTICE DART
 * EJERCICIO 18
 * Comprobar ganador del Tres en Raya
 */

bool comprobarGanador(List<List<int>> tablero) {

  // Comprobar las filas
  for (int i = 0; i < 3; i++) {
    if (tablero[i][0] != 0 &&
        tablero[i][0] == tablero[i][1] &&
        tablero[i][1] == tablero[i][2]) {
      return true;
    }
  }

  // Comprobar las columnas
  for (int i = 0; i < 3; i++) {
    if (tablero[0][i] != 0 &&
        tablero[0][i] == tablero[1][i] &&
        tablero[1][i] == tablero[2][i]) {
      return true;
    }
  }

  // Comprobar la diagonal principal
  if (tablero[0][0] != 0 &&
      tablero[0][0] == tablero[1][1] &&
      tablero[1][1] == tablero[2][2]) {
    return true;
  }

  // Comprobar la diagonal secundaria
  if (tablero[0][2] != 0 &&
      tablero[0][2] == tablero[1][1] &&
      tablero[1][1] == tablero[2][0]) {
    return true;
  }

  return false;
}

int obtenerGanador(List<List<int>> tablero) {
  if (comprobarGanador(tablero)) {

    // Buscar qué jugador tiene tres en raya
    for (int jugador = 1; jugador <= 2; jugador++) {

      // Comprobar filas
      for (int i = 0; i < 3; i++) {
        if (tablero[i][0] == jugador &&
            tablero[i][1] == jugador &&
            tablero[i][2] == jugador) {
          return jugador;
        }
      }

      // Comprobar columnas
      for (int i = 0; i < 3; i++) {
        if (tablero[0][i] == jugador &&
            tablero[1][i] == jugador &&
            tablero[2][i] == jugador) {
          return jugador;
        }
      }

      // Comprobar diagonales
      if (tablero[0][0] == jugador &&
          tablero[1][1] == jugador &&
          tablero[2][2] == jugador) {
        return jugador;
      }

      if (tablero[0][2] == jugador &&
          tablero[1][1] == jugador &&
          tablero[2][0] == jugador) {
        return jugador;
      }
    }
  }

  return 0;
}

void main() {
  List<List<int>> tablero = [
    [1, 2, 0],
    [2, 1, 0],
    [2, 1, 1]
  ];

  int ganador = obtenerGanador(tablero);

  if (ganador == 0) {
    print("No hay ganador.");
  } else {
    print("Ha ganado el jugador $ganador.");
  }
}