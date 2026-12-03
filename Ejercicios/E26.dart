/**
 * PRACTICE DART
 * EJERCICIO 26
 * Diccionario de cumpleaños
 */

import "dart:io";

void main() {
  Map<String, String> cumpleanos = {
    "Albert Einstein": "03/14/1879",
    "Benjamin Franklin": "01/17/1706",
    "Ada Lovelace": "12/10/1815"
  };

  print("Bienvenido al diccionario de cumpleaños.");
  print("Conocemos los cumpleaños de:");

  // Mostrar los nombres disponibles
  for (String nombre in cumpleanos.keys) {
    print(nombre);
  }

  print("");

  // Solicitar el nombre
  String nombre = "";

  print("¿De quién quieres consultar el cumpleaños?");
  nombre = stdin.readLineSync()!;

  if (cumpleanos.containsKey(nombre)) {
    print("$nombre cumple años el ${cumpleanos[nombre]}.");
  } else {
    print("No conocemos el cumpleaños de esa persona.");
  }
}