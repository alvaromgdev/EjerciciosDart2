/**
 * PRACTICE DART
 * EJERCICIO 15
 * Generador de contraseñas
 */

import "dart:math";
import "../common.dart";

void main() {

  // Caracteres disponibles para generar contraseñas
  String minusculas = "abcdefghijklmnopqrstuvwxyz";
  String mayusculas = "ABCDEFGHIJKLMNOPQRSTUVWXYZ";
  String numeros = "0123456789";
  String simbolos = "!@#\$%&*+-";

  // Mostrar las opciones de seguridad
  String opciones = """
  GENERADOR DE CONTRASEÑAS

  1. Débil
  2. Media
  3. Fuerte
  """;

  // Solicitar el nivel de seguridad
  int nivel = menu(opciones, 1, 3);

  // Seleccionar los caracteres según el nivel
  String caracteres = "";

  if (nivel == 1) {
    caracteres = minusculas;
  } else if (nivel == 2) {
    caracteres = minusculas + mayusculas;
  } else {
    caracteres = minusculas + mayusculas + numeros + simbolos;
  }

  // Solicitar la longitud de la contraseña
  int longitud = inputPositiveInt("¿Cuántos caracteres tendrá la contraseña? ");

  // Crear el generador de números aleatorios
  Random aleatorio = Random();

  // Variable donde construiremos la contraseña
  String password = "";

  // Generar cada carácter de la contraseña
  for (int i = 0; i < longitud; i++) {

    // Obtener una posición aleatoria de la cadena
    int posicion = aleatorio.nextInt(caracteres.length);

    // Añadir el carácter seleccionado a la contraseña
    password = password + caracteres[posicion];
  }

  // Mostrar la contraseña generada
  print("Contraseña generada: $password");
}