/**
 * PRACTICE DART
 * EJERCICIO 11
 * Primer y último elemento de un array
 */

List<int> primeroUltimo(List<int> lista) {

  List<int> nuevaLista = [];
  nuevaLista.add(lista[0]);
  nuevaLista.add(lista[lista.length - 1]);

  return nuevaLista;
}

void main() {

  List<int> a = [5, 10, 15, 20, 25];

  List<int> resultado = primeroUltimo(a);

  print(resultado);
}