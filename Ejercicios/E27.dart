/**
 * PRACTICE DART
 * EJERCICIO 27
 * Guardar cumpleaños en JSON
 */

import "dart:convert";
import "dart:io";

void main() {
  File archivo = File("birthdays.json");

  Map<String, String> cumpleanos = {};

  // Si el archivo existe, leer los datos
  if (archivo.existsSync()) {
    String contenido = archivo.readAsStringSync();

    Map<String, dynamic> datos = jsonDecode(contenido);

    for (String nombre in datos.keys) {
      cumpleanos[nombre] = datos[nombre].toString();
    }
  } else {
    // Crear los datos iniciales
    cumpleanos = {
      "Albert Einstein": "03/14/1879",
      "Benjamin Franklin": "01/17/1706",
      "Ada Lovelace": "12/10/1815"
    };

    // Guardar el diccionario inicial
    String json = jsonEncode(cumpleanos);
    archivo.writeAsStringSync(json);
  }

  // Mostrar los cumpleaños conocidos
  print("Cumpleaños conocidos:");

  for (String nombre in cumpleanos.keys) {
    print(nombre);
  }

  // Consultar un cumpleaños
  stdout.write("¿De quién quieres consultar el cumpleaños? ");
  String nombre = stdin.readLineSync()!;

  if (cumpleanos.containsKey(nombre)) {
    print("$nombre cumple años el ${cumpleanos[nombre]}.");
  } else {
    print("No conocemos a esa persona.");
  }

  // Añadir una persona nueva
  stdout.write("¿Quieres añadir un cumpleaños? (si/no): ");
  String respuesta = stdin.readLineSync()!.toLowerCase();

  if (respuesta == "si") {
    stdout.write("Nombre: ");
    String nuevoNombre = stdin.readLineSync()!;

    stdout.write("Cumpleaños (MM/DD/YYYY): ");
    String fecha = stdin.readLineSync()!;

    cumpleanos[nuevoNombre] = fecha;

    // Actualizar el archivo JSON
    String json = jsonEncode(cumpleanos);
    archivo.writeAsStringSync(json);

    print("Cumpleaños guardado.");
  }
}