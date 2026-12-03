import "dart:io";
import "examen_2025.dart";

void main() {

  // Solicitamos la primera cadena
  print("Introduzca la primera cadena de caracteres:");
  String stringA = stdin.readLineSync()!;

  // Solicitamos la segunda cadena
  print("Introduzca la segunda cadena de caracteres:");
  String stringB = stdin.readLineSync()!;

  // Primera llamada: ignoramos mayúsculas y minúsculas
  int distancia1 = distanciaHamming(stringA, stringB, false);

  if (distancia1 == -1) {
    print("Error: Las cadenas no tienen la misma longitud");
  } else {
    print("Distancia Hamming (case-insensitive): $distancia1");
  }

  // Segunda llamada: utilizamos el valor predeterminado (true)
  int distancia2 = distanciaHamming(stringA, stringB);

  if (distancia2 == -1) {
    print("Error: Las cadenas no tienen la misma longitud");
  } else {
    print("Distancia Hamming (case-sensitive): $distancia2");
  }
}