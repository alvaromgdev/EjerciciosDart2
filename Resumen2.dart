/**
 * PRACTICEDART - RESUMEN DE DART
 *
 * GUÍA DE REPASO
 *
 * 1. Tipos y variables
 * 2. Condicionales y bucles
 * 3. Listas y métodos de listas
 * 4. Recorrer listas
 * 5. Funciones
 * 6. Mapas y métodos de mapas
 * 7. Recorrer mapas
 * 8. Clases, atributos, constructores y métodos
 * 9. String y métodos de cadenas
 * 10. Números aleatorios
 * 11. Entrada por teclado
 * 12. Archivos y JSON
 */

import "dart:convert";
import "dart:io";
import "dart:math";

void main() {
  ejemploFunciones();
  ejemploListas();
  ejemploMapas();
  ejemploClases();
}

/* ============================================================
   1. TIPOS Y VARIABLES
   ============================================================ */

/**
 * int    -> números enteros
 * double -> números decimales
 * num    -> enteros o decimales
 * String -> texto
 * bool   -> true o false
 *
 * List<int> -> lista de enteros
 * List<String> -> lista de cadenas
 * Map<String, int> -> mapa con claves String y valores int
 *
 * Es recomendable declarar los tipos explícitamente.
 */

void ejemploVariables() {
  int edad = 22;
  double precio = 12.5;
  String nombre = "Ana";
  bool aprobado = true;

  print(edad);
  print(precio);
  print(nombre);
  print(aprobado);
}

/* ============================================================
   2. CONDICIONALES
   ============================================================ */

/**
 * Operadores de comparación:
 *
 * == igual
 * != distinto
 * >  mayor
 * <  menor
 * >= mayor o igual
 * <= menor o igual
 *
 * Operadores lógicos:
 *
 * && AND: ambas condiciones deben ser verdaderas
 * || OR: al menos una condición debe ser verdadera
 * !  NOT: invierte el valor booleano
 */

void ejemploCondicional(int numero) {
  if (numero > 0) {
    print("Positivo");
  } else if (numero < 0) {
    print("Negativo");
  } else {
    print("Cero");
  }
}

/* ============================================================
   3. BUCLES
   ============================================================ */

void ejemplosBucles() {

  // Bucle for: utiliza un índice
  for (int i = 0; i < 5; i++) {
    print(i);
  }

  // Bucle while: se repite mientras la condición sea true
  int contador = 0;

  while (contador < 3) {
    print(contador);
    contador++;
  }

  // Bucle for-in: recorre directamente los elementos
  List<String> nombres = ["Ana", "Luis", "Marta"];

  for (String nombre in nombres) {
    print(nombre);
  }
}

/* ============================================================
   4. LISTAS
   ============================================================ */

/**
 * Una lista almacena varios elementos en orden.
 *
 * Los índices empiezan en 0.
 */

void ejemploListas() {
  List<int> numeros = [10, 20, 30, 40];

  // Acceder a elementos
  print(numeros[0]); // Primer elemento
  print(numeros[numeros.length - 1]); // Último elemento

  // Longitud de la lista
  print(numeros.length);

  // Añadir un elemento al final
  numeros.add(50);

  // Añadir varios elementos
  numeros.addAll([60, 70]);

  // Insertar un elemento en una posición
  numeros.insert(1, 15);

  // Eliminar por valor
  numeros.remove(30);

  // Eliminar por índice
  numeros.removeAt(0);

  // Comprobar si contiene un elemento
  print(numeros.contains(40));

  // Obtener la posición de un elemento
  print(numeros.indexOf(40));

  // Ordenar la lista
  numeros.sort();

  // Invertir la lista
  List<int> invertida = numeros.reversed.toList();

  print(invertida);

  // Obtener una parte de la lista
  List<int> parte = numeros.sublist(0, 2);

  print(parte);

  // Eliminar duplicados
  List<int> conDuplicados = [1, 2, 2, 3, 1];

  List<int> sinDuplicados = conDuplicados.toSet().toList();

  print(sinDuplicados);
}

/**
 * MÉTODOS IMPORTANTES DE LIST
 *
 * lista.add(elemento)
 *     Añade un elemento al final.
 *
 * lista.addAll(otraLista)
 *     Añade todos los elementos de otra lista.
 *
 * lista.insert(indice, elemento)
 *     Inserta un elemento en una posición.
 *
 * lista.remove(elemento)
 *     Elimina la primera coincidencia.
 *
 * lista.removeAt(indice)
 *     Elimina el elemento de una posición.
 *
 * lista.contains(elemento)
 *     Comprueba si existe un elemento.
 *
 * lista.indexOf(elemento)
 *     Devuelve el índice o -1 si no existe.
 *
 * lista.length
 *     Devuelve la cantidad de elementos.
 *
 * lista.isEmpty
 *     Indica si está vacía.
 *
 * lista.isNotEmpty
 *     Indica si tiene elementos.
 *
 * lista.sort()
 *     Ordena la lista.
 *
 * lista.reversed
 *     Permite recorrerla al revés.
 *
 * lista.reversed.toList()
 *     Crea una lista invertida.
 *
 * lista.sublist(inicio, fin)
 *     Obtiene una parte de la lista.
 *
 * lista.toSet().toList()
 *     Elimina los elementos duplicados.
 */

/* ============================================================
   5. RECORRER LISTAS CON BUCLES
   ============================================================ */

void ejemplosRecorrerListas() {
  List<int> lista = [5, 10, 15, 20];

  // A) Recorrer utilizando un índice
  for (int i = 0; i < lista.length; i++) {
    print("Índice $i: ${lista[i]}");
  }

  // B) Recorrer utilizando for-in
  for (int numero in lista) {
    print(numero);
  }

  // C) Filtrar elementos y crear otra lista
  List<int> pares = [];

  for (int numero in lista) {
    if (numero % 2 == 0) {
      pares.add(numero);
    }
  }

  print(pares);
}

/**
 * EJEMPLO: ELEMENTOS COMUNES SIN REPETIR
 */

List<int> elementosComunes(List<int> listaA, List<int> listaB) {
  List<int> comunes = [];

  for (int elemento in listaA) {
    if (listaB.contains(elemento) &&
        comunes.contains(elemento) == false) {
      comunes.add(elemento);
    }
  }

  return comunes;
}

/**
 * EJEMPLO: PRIMER Y ÚLTIMO ELEMENTO
 *
 * La lista debe tener al menos un elemento.
 */

List<int> primeroYUltimo(List<int> lista) {
  return [lista[0], lista[lista.length - 1]];
}

/* ============================================================
   6. FUNCIONES
   ============================================================ */

/**
 * ESTRUCTURA GENERAL
 *
 * tipoRetorno nombreFuncion(tipo parametro) {
 *   instrucciones;
 *   return valor;
 * }
 *
 * void significa que no devuelve ningún valor.
 *
 * return devuelve un valor al lugar donde se llamó la función.
 */

// Función sin parámetros y sin retorno
void saludar() {
  print("Hola");
}

// Función con parámetros y sin retorno
void mostrarNombre(String nombre) {
  print("Nombre: $nombre");
}

// Función con parámetros y retorno
int sumar(int numeroA, int numeroB) {
  return numeroA + numeroB;
}

// Función que devuelve un booleano
bool esPar(int numero) {
  return numero % 2 == 0;
}

// Parámetro opcional con valor por defecto
int multiplicar(int numero, [int factor = 2]) {
  return numero * factor;
}

// Parámetros nombrados
String crearMensaje({required String nombre, int edad = 0}) {
  return "$nombre tiene $edad años";
}

void ejemploFunciones() {
  saludar();

  mostrarNombre("Ana");

  print(sumar(4, 5));

  print(esPar(8));

  print(multiplicar(4));

  print(multiplicar(4, 3));

  print(crearMensaje(nombre: "Luis", edad: 20));
}

/**
 * RECURSIÓN
 *
 * Una función recursiva se llama a sí misma.
 * Necesita un caso base para detenerse.
 */

int factorial(int numero) {
  if (numero <= 1) {
    return 1;
  }

  return numero * factorial(numero - 1);
}

/**
 * EJEMPLO: MAYOR DE TRES NÚMEROS
 *
 * Sin utilizar max().
 */

int mayorDeTres(int a, int b, int c) {
  int mayor = a;

  if (b > mayor) {
    mayor = b;
  }

  if (c > mayor) {
    mayor = c;
  }

  return mayor;
}

/* ============================================================
   7. MAPAS (MAP)
   ============================================================ */

/**
 * Un Map guarda parejas de clave y valor.
 *
 * Map<String, String>
 *     Claves String y valores String.
 *
 * Map<String, int>
 *     Claves String y valores int.
 */

void ejemploMapas() {
  Map<String, String> cumpleanos = {
    "Ada Lovelace": "10/12/1815",
    "Albert Einstein": "03/14/1879"
  };

  // Obtener un valor usando su clave
  print(cumpleanos["Ada Lovelace"]);

  // Añadir una pareja nueva
  cumpleanos["Grace Hopper"] = "12/09/1906";

  // Comprobar si existe una clave
  print(cumpleanos.containsKey("Ada Lovelace"));

  // Comprobar si existe un valor
  print(cumpleanos.containsValue("03/14/1879"));

  // Obtener las claves
  print(cumpleanos.keys);

  // Obtener los valores
  print(cumpleanos.values);

  // Cantidad de parejas
  print(cumpleanos.length);

  // Eliminar una pareja por su clave
  cumpleanos.remove("Grace Hopper");
}

/**
 * MÉTODOS IMPORTANTES DE MAP
 *
 * mapa[clave]
 *     Obtiene el valor asociado a la clave.
 *
 * mapa[clave] = valor
 *     Añade una pareja o actualiza su valor.
 *
 * mapa.containsKey(clave)
 *     Comprueba si existe la clave.
 *
 * mapa.containsValue(valor)
 *     Comprueba si existe el valor.
 *
 * mapa.keys
 *     Devuelve las claves.
 *
 * mapa.values
 *     Devuelve los valores.
 *
 * mapa.length
 *     Número de parejas.
 *
 * mapa.remove(clave)
 *     Elimina la pareja con esa clave.
 *
 * mapa.clear()
 *     Elimina todas las parejas.
 */

/* ============================================================
   8. RECORRER MAPAS
   ============================================================ */

void ejemplosRecorrerMapas() {
  Map<String, int> notas = {
    "Ana": 8,
    "Luis": 6,
    "Marta": 9
  };

  // A) Recorrer las claves
  for (String nombre in notas.keys) {
    print(nombre);
  }

  // B) Recorrer los valores
  for (int nota in notas.values) {
    print(nota);
  }

  // C) Recorrer claves y obtener sus valores
  for (String nombre in notas.keys) {
    print("$nombre: ${notas[nombre]}");
  }

  // D) Contar valores según una condición
  int aprobados = 0;

  for (int nota in notas.values) {
    if (nota >= 5) {
      aprobados++;
    }
  }

  print("Aprobados: $aprobados");
}

/**
 * EJEMPLO: CONTAR ELEMENTOS POR CATEGORÍA
 *
 * Este patrón sirve para contar cumpleaños por mes,
 * palabras por inicial, votos por opción, etc.
 */

Map<String, int> contarPorMes(List<String> fechas) {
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

  Map<String, int> contador = {};

  for (String fecha in fechas) {
    List<String> partes = fecha.split("/");

    int numeroMes = int.parse(partes[0]);

    String mes = meses[numeroMes - 1];

    if (contador.containsKey(mes)) {
      contador[mes] = contador[mes]! + 1;
    } else {
      contador[mes] = 1;
    }
  }

  return contador;
}

/* ============================================================
   9. CLASES, ATRIBUTOS, CONSTRUCTORES Y MÉTODOS
   ============================================================ */

/**
 * Una clase es una plantilla para crear objetos.
 *
 * Atributos:
 *     Datos que tiene el objeto.
 *
 * Constructor:
 *     Se utiliza para crear e inicializar el objeto.
 *
 * Métodos:
 *     Funciones definidas dentro de la clase.
 *
 * En Dart, un atributo que empieza por _ es privado
 * dentro de su biblioteca.
 */

class Persona {
  // Atributos
  String _nombre;
  int _edad;

  // Constructor
  Persona(this._nombre, this._edad);

  // Getter: permite consultar un atributo
  String get nombre {
    return _nombre;
  }

  int get edad {
    return _edad;
  }

  // Setter: permite modificar un atributo
  set nombre(String nuevoNombre) {
    _nombre = nuevoNombre;
  }

  set edad(int nuevaEdad) {
    if (nuevaEdad >= 0) {
      _edad = nuevaEdad;
    }
  }

  // Método de instancia
  void presentarse() {
    print("Hola, soy $_nombre y tengo $_edad años.");
  }

  // Método que devuelve un valor
  bool esMayorDeEdad() {
    return _edad >= 18;
  }
}

void ejemploClases() {
  // Crear un objeto
  Persona persona = Persona("Ana", 20);

  // Llamar a un método
  persona.presentarse();

  // Consultar getters
  print(persona.nombre);
  print(persona.edad);

  // Modificar mediante setters
  persona.nombre = "Ana María";
  persona.edad = 21;

  print(persona.esMayorDeEdad());
}

/**
 * EJEMPLO DE CLASE CON UNA LISTA Y MÉTODOS
 *
 * Una pila funciona como una pila de platos:
 * el último elemento añadido es el primero que sale.
 */

class Pila {
  List<int> _elementos = [];

  // Añadir un elemento
  void push(int elemento) {
    _elementos.add(elemento);
  }

  // Sacar el último elemento
  int? pop() {
    if (_elementos.isEmpty) {
      return null;
    }

    return _elementos.removeLast();
  }

  // Consultar los elementos
  List<int> getPila() {
    return _elementos;
  }

  // Consultar si está vacía
  bool estaVacia() {
    return _elementos.isEmpty;
  }

  // Consultar la cantidad de elementos
  int longitud() {
    return _elementos.length;
  }
}

/* ============================================================
   10. STRING Y MÉTODOS DE CADENAS
   ============================================================ */

void ejemploString() {
  String frase = "  Hola Dart  ";

  print(frase.length);

  print(frase.toUpperCase());

  print(frase.toLowerCase());

  print(frase.trim());

  print(frase.contains("Dart"));

  print(frase.replaceAll("Dart", "Mundo"));

  // Dividir una frase en palabras
  List<String> palabras = frase.trim().split(" ");

  print(palabras);

  // Invertir el orden de las palabras
  String fraseInvertida = palabras.reversed.join(" ");

  print(fraseInvertida);
}

/**
 * MÉTODOS IMPORTANTES DE STRING
 *
 * texto.length
 *     Longitud del texto.
 *
 * texto.toLowerCase()
 *     Convierte a minúsculas.
 *
 * texto.toUpperCase()
 *     Convierte a mayúsculas.
 *
 * texto.contains("abc")
 *     Comprueba si contiene un fragmento.
 *
 * texto.startsWith("A")
 *     Comprueba si empieza por un fragmento.
 *
 * texto.endsWith("z")
 *     Comprueba si termina por un fragmento.
 *
 * texto.replaceAll("a", "b")
 *     Reemplaza todas las coincidencias.
 *
 * texto.split(" ")
 *     Divide el texto y devuelve una lista.
 *
 * texto.trim()
 *     Elimina espacios al principio y al final.
 *
 * texto.substring(inicio, fin)
 *     Obtiene una parte del texto.
 *
 * texto[i]
 *     Obtiene el carácter de una posición.
 */

/* ============================================================
   11. NÚMEROS ALEATORIOS
   ============================================================ */

void ejemploAleatorio() {
  Random aleatorio = Random();

  // Número entre 0 y 99
  int numero = aleatorio.nextInt(100);

  // Número entre 1 y 100
  int numeroEntre1y100 = 1 + aleatorio.nextInt(100);

  List<String> opciones = ["piedra", "papel", "tijera"];

  // Obtener un índice aleatorio válido
  int indice = aleatorio.nextInt(opciones.length);

  String opcion = opciones[indice];

  print(numero);
  print(numeroEntre1y100);
  print(opcion);
}

/**
 * Random()
 *     Crea un generador aleatorio.
 *
 * aleatorio.nextInt(maximo)
 *     Devuelve un entero desde 0 hasta maximo - 1.
 *
 * Para obtener un número entre 1 y 100:
 *     1 + aleatorio.nextInt(100)
 *
 * Para elegir un elemento aleatorio de una lista:
 *     lista[aleatorio.nextInt(lista.length)]
 */

/* ============================================================
   12. ENTRADA POR TECLADO
   ============================================================ */

void ejemploEntradaTeclado() {
  stdout.write("Introduce tu nombre: ");

  String nombre = stdin.readLineSync()!;

  stdout.write("Introduce tu edad: ");

  int edad = int.parse(stdin.readLineSync()!);

  print("$nombre tiene $edad años.");
}

/**
 * stdin.readLineSync()!
 *     Lee una línea de texto.
 *
 * int.parse(texto)
 *     Convierte texto a entero.
 *
 * double.parse(texto)
 *     Convierte texto a decimal.
 *
 * try/catch
 *     Permite controlar errores de conversión.
 */

/* ============================================================
   13. ARCHIVOS Y JSON
   ============================================================ */

void ejemploArchivosYJson() {
  Map<String, String> datos = {
    "nombre": "Ada",
    "cumpleaños": "10/12/1815"
  };

  // Convertir Map a texto JSON
  String json = jsonEncode(datos);

  print(json);

  // Convertir texto JSON a Map
  Map<String, dynamic> datosLeidos = jsonDecode(json);

  print(datosLeidos["nombre"]);
}

/**
 * ARCHIVOS DE TEXTO
 *
 * File archivo = File("datos.txt");
 *
 * Leer todo el contenido:
 * String texto = archivo.readAsStringSync();
 *
 * Leer línea por línea:
 * List<String> lineas = archivo.readAsLinesSync();
 *
 * Escribir texto:
 * archivo.writeAsStringSync("contenido");
 *
 *
 * JSON
 *
 * jsonEncode(objeto)
 *     Convierte un objeto de Dart en texto JSON.
 *
 * jsonDecode(texto)
 *     Convierte texto JSON en un objeto de Dart.
 */

/* ============================================================
   14. PATRONES IMPORTANTES PARA LOS EJERCICIOS
   ============================================================ */

/**
 * FILTRAR UNA LISTA
 *
 * List<int> resultado = [];
 *
 * for (int elemento in lista) {
 *   if (condicion) {
 *     resultado.add(elemento);
 *   }
 * }
 *
 *
 * BUSCAR EN UNA LISTA
 *
 * bool encontrado = false;
 *
 * for (int elemento in lista) {
 *   if (elemento == buscado) {
 *     encontrado = true;
 *   }
 * }
 *
 *
 * RECORRER UN MAP
 *
 * for (String clave in mapa.keys) {
 *   print("$clave: ${mapa[clave]}");
 * }
 *
 *
 * CONTAR CON UN MAP
 *
 * if (contador.containsKey(clave)) {
 *   contador[clave] = contador[clave]! + 1;
 * } else {
 *   contador[clave] = 1;
 * }
 *
 *
 * FUNCIÓN QUE DEVUELVE UN VALOR
 *
 * int calcular(int numero) {
 *   return numero * 2;
 * }
 *
 *
 * MÉTODO DE UNA CLASE
 *
 * class Contador {
 *   int valor = 0;
 *
 *   void incrementar() {
 *     valor++;
 *   }
 * }
 *
 * Contador contador = Contador();
 * contador.incrementar();
 */