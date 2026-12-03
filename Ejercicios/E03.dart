/**
 * PRACTICE DART
 * EJERCICIO 3
 * Elementos de lista
 */

void main() {

  List<int> a = [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89];

  for (var i in a) {
    if (i < 5) {
      print(i);
    }
  }
}