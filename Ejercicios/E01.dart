/**
 * PRACTICE DART
 * EJERCICIO 1
 * Nombre, edad y años hasta cumplir 100
 */

import "dart:io";
import "../common.dart";

void main() {

  print("Introduzca su nombre:");
  String nombre = stdin.readLineSync()!;

  int edad = inputPositiveInt("Introduzca su edad:");

  int anosRestantes = 100 - edad;

  print("$nombre cumplirá 100 años dentro de $anosRestantes años");
}