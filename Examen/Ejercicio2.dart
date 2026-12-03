import "examen_2025.dart";

void main() {

  // Caso 1: La sublista está incluida consecutivamente
  List<int> lista1 = [1, 2, 3, 4, 5];
  List<int> sublista1 = [3, 4];

  // Caso 2: Los elementos existen, pero no son consecutivos
  List<int> lista2 = [1, 2, 3, 4, 5];
  List<int> sublista2 = [2, 4];

  // Caso 3: Los elementos de la sublista no existen
  List<int> lista3 = [1, 2, 3, 4, 5];
  List<int> sublista3 = [6, 7];

  // Caso 4: Ambas listas son iguales
  List<int> lista4 = [1, 2, 3];
  List<int> sublista4 = [1, 2, 3];

  // Ejecutamos las pruebas
  print("CASO 1: ${esSublista(lista1, sublista1)}");
  print("CASO 2: ${esSublista(lista2, sublista2)}");
  print("CASO 3: ${esSublista(lista3, sublista3)}");
  print("CASO 4: ${esSublista(lista4, sublista4)}");
}