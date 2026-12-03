/**
 * PRACTICE DART
 * EJERCICIO 8
 * Piedra, papel o tijera
 */

import "dart:io";
import "dart:math";

void main() {

  // Opciones disponibles para el juego
  List<String> opciones = ["piedra", "papel", "tijera"];

  // Pedimos la elección del jugador
  print("Elige piedra, papel o tijera:");
  String jugador = stdin.readLineSync()!.toLowerCase();

  // Comprobamos que la elección sea válida
  if (!opciones.contains(jugador)) {
    print("Error: Debes elegir piedra, papel o tijera.");
  } else {

    // Generamos la elección aleatoria del ordenador
    Random aleatorio = Random();

    int indice = aleatorio.nextInt(opciones.length);

    String ordenador = opciones[indice];

    // Mostramos las elecciones
    print("Tú has elegido: $jugador");
    print("El ordenador ha elegido: $ordenador");

    // Comparamos las elecciones
    if (jugador == ordenador) {

      print("¡Empate!");

    } else if (jugador == "piedra" && ordenador == "tijera") {

      print("¡Has ganado!");

    } else if (jugador == "papel" && ordenador == "piedra") {

      print("¡Has ganado!");

    } else if (jugador == "tijera" && ordenador == "papel") {

      print("¡Has ganado!");

    } else {

      print("¡Ha ganado el ordenador!");

    }
  }
}