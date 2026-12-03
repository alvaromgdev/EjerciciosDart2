/**
 * PRACTICE DART
 * EJERCICIO 16
 * Cows and Bulls
 */

import "dart:math";
import "../common.dart";

void main() {
  Random aleatorio = Random();

  // Generar un número entre 1000 y 9999
  int numeroSecreto = 1000 + aleatorio.nextInt(9000);

  // Convertir el número a String para comparar sus cifras
  String secreto = numeroSecreto.toString();

  int intentos = 0;
  bool acertado = false;

  while (acertado == false) {
    int numeroUsuario = inputInt("Adivina el número de 4 cifras: ");
    String usuario = numeroUsuario.toString();

    if (usuario.length != 4) {
      print("Debes introducir un número de 4 cifras.");
    } else {
      intentos++;

      int vacas = 0;
      int toros = 0;

      // Marcar las cifras que ya se han utilizado
      List<bool> secretoUsado = [false, false, false, false];
      List<bool> usuarioUsado = [false, false, false, false];

      // Primera pasada: cifras en la posición correcta
      for (int i = 0; i < 4; i++) {
        if (usuario[i] == secreto[i]) {
          vacas++;
          secretoUsado[i] = true;
          usuarioUsado[i] = true;
        }
      }

      // Segunda pasada: cifras correctas en otra posición
      for (int i = 0; i < 4; i++) {
        if (usuarioUsado[i] == false) {
          for (int j = 0; j < 4; j++) {
            if (secretoUsado[j] == false && usuario[i] == secreto[j]) {
              toros++;
              secretoUsado[j] = true;
              usuarioUsado[i] = true;
              break;
            }
          }
        }
      }

      print("Vacas: $vacas");
      print("Toros: $toros");

      if (vacas == 4) {
        acertado = true;
        print("¡Has acertado!");
        print("Número secreto: $secreto");
        print("Intentos realizados: $intentos");
      }
    }
  }
}