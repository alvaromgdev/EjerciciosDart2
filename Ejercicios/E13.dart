/**
 * PRACTICE DART
 * EJERCICIO 13
 * Eliminar duplicados de una lista
 */

List<int> eliminarDuplicados(List<int> lista) {
  List<int> listaSinDuplicados = lista.toSet().toList();
  return listaSinDuplicados;
}

void main() {
  List<int> numeros = [1, 2, 2, 3, 4, 4, 5];
  List<int> numerosSinDuplicados = eliminarDuplicados(numeros);
  print("Lista original: $numeros");
  print("Lista sin duplicados: $numerosSinDuplicados");
}