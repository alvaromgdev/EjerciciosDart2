/**
 * PRACTICE DART
 * EJERCICIO 28
 * Contar cumpleaños por mes
 */

import "dart:convert";
import "dart:io";

void main() {
  File archivo = File("birthdays.json");

  // Leer el archivo JSON
  String contenido = archivo.readAsStringSync();

  Map<String, dynamic> cumpleanos = jsonDecode(contenido);

  // Lista con los nombres de los meses
  List<String> meses = [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
  ];

  // Diccionario para contar los cumpleaños
  Map<String, int> contadorMeses = {};

  // Recorrer todos los cumpleaños
  for (String nombre in cumpleanos.keys) {
    String fecha = cumpleanos[nombre].toString();

    // Separar la fecha por las barras
    List<String> partes = fecha.split("/");

    // Obtener el mes
    int numeroMes = int.parse(partes[0]);

    // Convertir el número en nombre del mes
    String mes = meses[numeroMes - 1];

    // Contar el cumpleaños de ese mes
    if (contadorMeses.containsKey(mes)) {
      contadorMeses[mes] = contadorMeses[mes]! + 1;
    } else {
      contadorMeses[mes] = 1;
    }
  }

  // Mostrar el resultado en formato JSON
  String resultado = jsonEncode(contadorMeses);

  print(resultado);
}