int distanciaHamming(String stringA, String stringB, [bool caseSensitive = true]) {
  
  int distancia;
  int contador = 0;

  if (!caseSensitive) {
      stringA = stringA.toUpperCase();
      stringB = stringB.toUpperCase();
  }

  if (stringA.length == stringB.length) {
    
    for (int i = 0; i < stringA.length; i++) {
      if (stringA[i] != stringB[i]) {
        contador++;
      }
    }
    distancia = contador;
  } else {
    distancia = -1;
  }
  return distancia;
}

bool esSublista(List<int> lista, List<int> sublista) {

  // Si la sublista es más grande, no puede estar incluida.
  if (sublista.length > lista.length) {
    return false;
  }

  for (int i = 0; i <= lista.length - sublista.length; i++) {

    bool coincide = true;

    for (int j = 0; j < sublista.length; j++) {

      if (sublista[j] != lista[i + j]) {
        coincide = false;
      }
    }

    if (coincide) {
      return true;
    }
  }

  return false;
}