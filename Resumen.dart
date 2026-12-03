import 'dart:io';
import 'dart:math';
import 'dart:convert';

/*
============================================================
                  MEGA CHULETA DART - PMDM
============================================================

RELACION 1: COMPLETA
RELACION 2: COMPLETA
RELACION 3: HASTA EL EJERCICIO 15

INDICE (BUSCAR CON CTRL + F):

1. Variables y tipos de datos
2. Const, final y var
3. Nullable y null safety
4. Operadores
5. Condicionales
6. Switch y calculadora
7. Bucles
8. Entrada por consola
9. Try, catch y finally
10. Funciones
11. Parametros opcionales
12. DateTime y Duration
13. Clasificar triangulos
14. Ecuacion de segundo grado
15. Tablas de multiplicar
16. Suma de naturales
17. Factorial
18. MCD - Euclides
19. Cociente y resto
20. Conversion de bases
21. Numeros primos
22. Recursividad
23. Fibonacci
24. Random y dados
25. Adivinar numero
26. List
27. Map
28. Set
29. Enum
30. Record
31. Estadisticas y temperaturas
32. String y sus metodos
33. Parse y conversiones
34. Invertir palabras y caracteres
35. Palindromos
36. Buscar subcadenas
37. Expresiones regulares
38. Validar color RGB
39. Validar URL
40. Validar email
41. Validar DNI
42. Menu reutilizable
43. Menu de listas
44. Menu de mapas
45. Librerias propias
46. URI
47. Errores tipicos de examen

============================================================
*/

void main() {
  // LLAMAR ACA A LA FUNCION QUE QUERAMOS PROBAR.

  variables();

  // operadores();
  // print(factorial(5));
  // print(mcd(24, 36));
  // print(esPrimo(7));
  // print(fibonacci(10));
  // print(validarDNI("12345678Z"));
  // menuColores();
  // menuWhatsapp();
  // ejemploURI();
}

// ==========================================================
// 01. VARIABLES Y TIPOS DE DATOS
// ==========================================================

void variables() {
  int entero = 10;
  double decimal = 3.14;
  String nombre = "Camilo";
  bool activo = true;
  num numero = 3.5;

  // dynamic permite cambiar de tipo.
  dynamic variable = 10;
  variable = "Hola";
  variable = true;

  // List: permite repetidos y tiene indices.
  List<int> numeros = [1, 2, 3, 4];

  // Map: almacena claves y valores.
  Map<String, int> personas = {
    "Camilo": 20,
    "Alexis": 18
  };

  // Set: no permite elementos repetidos.
  Set<int> conjunto = {1, 2, 3};

  // Record: agrupa varios valores de diferentes tipos.
  (String, int) persona = ("Camilo", 20);

  print(entero);
  print(decimal);
  print(nombre);
  print(activo);
  print(numero);
  print(variable);
  print(numeros);
  print(personas);
  print(conjunto);
  print(persona);

  // Interpolacion de Strings.
  print("Hola $nombre");
  print("El resultado es ${entero + 5}");

  // Saber el tipo de una variable.
  print(entero.runtimeType);

  // Comprobar el tipo.
  print(entero is int);
  print(entero is! String);
}

// ==========================================================
// 02. CONST, FINAL Y VAR
// ==========================================================

void constantes() {
  // const: valor conocido durante la compilacion.
  const double pi = 3.141592;

  // final: se asigna una vez durante la ejecucion.
  final DateTime ahora = DateTime.now();

  int anyo = ahora.year;

  bool bisiesto =
      anyo % 400 == 0 ||
      (anyo % 4 == 0 && anyo % 100 != 0);

  final int diasDelAnyo = bisiesto ? 366 : 365;

  // var: Dart deduce el tipo.
  var nombre = "Camilo";
  nombre = "Alexis";

  // nombre = 5; ERROR: sigue siendo String.

  // late: se inicializa posteriormente.
  late String mensaje;
  mensaje = "Hola";

  print(pi);
  print(ahora);
  print(diasDelAnyo);
  print(nombre);
  print(mensaje);
}

// ==========================================================
// 03. NULLABLE Y NULL SAFETY
// ==========================================================

void nullSafety() {
  // ? permite que una variable sea null.

  String? nombre;
  int? edad = null;
  double? precio;

  print(nombre);
  print(edad);
  print(precio);

  // ?? utiliza un valor alternativo si es null.
  print(nombre ?? "Desconocido");

  // ??= asigna solamente si la variable es null.
  nombre ??= "Camilo";

  // ?. accede al metodo solamente si no es null.
  String? apellido;
  print(apellido?.toUpperCase());

  // ! afirma que una variable NO es null.
  String? texto = "Hola";
  print(texto!.length);

  // CUIDADO: usar ! sobre null produce un error.

  // Comprobacion tradicional.
  if (edad != null) {
    print(edad + 1);
  } else {
    print("Edad desconocida");
  }

  // Lista nullable.
  List<int>? lista;

  // Lista que permite elementos null.
  List<int?> lista2 = [1, null, 3];

  // Map que permite valores null.
  Map<String, int?> personas = {
    "Camilo": 20,
    "Alexis": null
  };

  print(lista);
  print(lista2);
  print(personas["Alexis"] ?? "Desconocida");
}

// ==========================================================
// 04. OPERADORES
// ==========================================================

void operadores() {
  int a = 10;
  int b = 3;

  // ARITMETICOS
  print(a + b);  // Suma: 13
  print(a - b);  // Resta: 7
  print(a * b);  // Multiplicacion: 30
  print(a / b);  // Division decimal: 3.333...
  print(a ~/ b); // Division entera: 3
  print(a % b);  // Resto: 1

  // RELACIONALES
  print(a == b); // Igual
  print(a != b); // Distinto
  print(a > b);
  print(a < b);
  print(a >= b);
  print(a <= b);

  // LOGICOS
  print(a > 0 && b > 0); // AND
  print(a > 0 || b > 0); // OR
  print(!(a > 0));       // NOT

  // ASIGNACION
  a += 2;
  a -= 2;
  a *= 2;
  a ~/= 2;
  a %= 3;

  // INCREMENTO Y DECREMENTO
  a++;
  a--;
  ++a;
  --a;

  // OPERADOR TERNARIO
  String resultado = a >= 5 ? "Aprobado" : "Suspenso";

  print(resultado);

  // FUNCIONES MATEMATICAS (dart:math)
  print(sqrt(25));   // Raiz cuadrada.
  print(pow(2, 3));  // Potencia.
  print(max(10, 5));
  print(min(10, 5));

  print((-10).abs()); // Valor absoluto.
  print(3.7.round()); // Redondear.
  print(3.7.floor()); // Redondear hacia abajo.
  print(3.2.ceil());  // Redondear hacia arriba.
  print(3.9.toInt()); // Elimina decimales.
  print(5.toDouble());
}

// ==========================================================
// 05. CONDICIONALES
// ==========================================================

void condicionales() {
  int nota = 7;

  if (nota >= 9) {
    print("Sobresaliente");
  } else if (nota >= 7) {
    print("Notable");
  } else if (nota >= 5) {
    print("Aprobado");
  } else {
    print("Suspenso");
  }

  // Comprobar si un numero es par.
  if (nota % 2 == 0) {
    print("Par");
  } else {
    print("Impar");
  }
}

// ==========================================================
// 06. SWITCH Y CALCULADORA
// ==========================================================

void calculadora(int a, int b, String operador) {
  switch (operador) {
    case "+":
      print(a + b);
      break;

    case "-":
      print(a - b);
      break;

    case "*":
      print(a * b);
      break;

    case "/":
      if (b != 0) {
        print(a / b);
      } else {
        print("No se puede dividir entre cero");
      }
      break;

    case "~/":
      if (b != 0) {
        print(a ~/ b);
      } else {
        print("No se puede dividir entre cero");
      }
      break;

    case "%":
      if (b != 0) {
        print(a % b);
      } else {
        print("No se puede dividir entre cero");
      }
      break;

    default:
      print("Operador incorrecto");
  }
}

// ==========================================================
// 07. BUCLES
// ==========================================================

void bucles() {
  // FOR: sabemos cuantas veces se repite.
  for (int i = 0; i < 10; i++) {
    print(i);
  }

  // FOR descendente.
  for (int i = 10; i >= 0; i--) {
    print(i);
  }

  // WHILE: comprueba antes de ejecutar.
  int contador = 0;

  while (contador < 5) {
    print(contador);
    contador++;
  }

  // DO WHILE: se ejecuta al menos una vez.
  int numero = 0;

  do {
    print(numero);
    numero++;
  } while (numero < 5);

  List<String> nombres = ["Camilo", "Alexis"];

  // FOR tradicional con indices.
  for (int i = 0; i < nombres.length; i++) {
    print(nombres[i]);
  }

  // FOR IN: recorre directamente los elementos.
  for (String nombre in nombres) {
    print(nombre);
  }

  // FOREACH.
  nombres.forEach((nombre) {
    print(nombre);
  });

  // BREAK: termina el bucle.
  for (int i = 0; i < 10; i++) {
    if (i == 5) {
      break;
    }
    print(i);
  }

  // CONTINUE: salta a la siguiente iteracion.
  for (int i = 0; i < 10; i++) {
    if (i == 5) {
      continue;
    }
    print(i);
  }
}

// ==========================================================
// 08. ENTRADA POR CONSOLA - DART:IO
// ==========================================================

void entradaConsola() {
  // print introduce salto de linea.
  print("Introduce tu nombre:");

  // stdout.write NO introduce salto de linea.
  stdout.write("Nombre: ");

  // stdin.readLineSync devuelve String?
  String? nombre = stdin.readLineSync();

  print("Hola ${nombre ?? 'Desconocido'}");

  // Convertir String a int.
  stdout.write("Introduce un numero: ");

  int numero = int.parse(stdin.readLineSync()!);

  // Convertir String a double.
  stdout.write("Introduce un decimal: ");

  double decimal = double.parse(stdin.readLineSync()!);

  print(numero);
  print(decimal);

  // Estas conversiones pueden lanzar FormatException.
  // Para evitarlas usar try-catch o tryParse.
}

// FUNCION REUTILIZABLE PARA PEDIR ENTEROS.

int inputInt(String mensaje) {
  while (true) {
    stdout.write(mensaje);

    try {
      return int.parse(stdin.readLineSync() ?? "");
    } on FormatException {
      print("Introduce un numero entero valido");
    }
  }
}

// FUNCION PARA PEDIR ENTEROS POSITIVOS O CERO.

int inputIntPositivo(String mensaje) {
  int numero;

  do {
    numero = inputInt(mensaje);

    if (numero < 0) {
      print("El numero no puede ser negativo");
    }
  } while (numero < 0);

  return numero;
}

// FUNCION REUTILIZABLE PARA PEDIR DECIMALES.

double inputDouble(String mensaje) {
  while (true) {
    stdout.write(mensaje);

    try {
      return double.parse(stdin.readLineSync() ?? "");
    } on FormatException {
      print("Introduce un decimal valido");
    }
  }
}

// FUNCION REUTILIZABLE PARA PEDIR STRING NO VACIO.

String inputString(String mensaje) {
  String texto;

  do {
    stdout.write(mensaje);
    texto = stdin.readLineSync()?.trim() ?? "";

    if (texto.isEmpty) {
      print("No puedes dejar el campo vacio");
    }
  } while (texto.isEmpty);

  return texto;
}

// ALTERNATIVA CON TRYPARSE, SIN TRY-CATCH.

int inputIntAlternativo(String mensaje) {
  int? numero;

  do {
    stdout.write(mensaje);

    numero = int.tryParse(stdin.readLineSync() ?? "");

    if (numero == null) {
      print("Numero incorrecto");
    }
  } while (numero == null);

  return numero;
}

// ==========================================================
// 09. TRY, CATCH Y FINALLY
// ==========================================================

void excepciones() {
  try {
    int numero = int.parse("Hola");
    print(numero);
  } on FormatException catch (e) {
    print("Formato incorrecto: $e");
  } catch (e) {
    print("Otro error: $e");
  } finally {
    // Se ejecuta haya error o no.
    print("Fin del programa");
  }
}

// LANZAR NUESTRAS PROPIAS EXCEPCIONES.

void comprobarEdad(int edad) {
  if (edad < 0) {
    throw Exception("La edad no puede ser negativa");
  }

  print(edad);
}

// ==========================================================
// 10. FUNCIONES
// ==========================================================

// Sin parametros y sin retorno.
void saludar() {
  print("Hola");
}

// Con parametros y sin retorno.
void saludarPersona(String nombre) {
  print("Hola $nombre");
}

// Con parametros y con retorno.
int sumar(int a, int b) {
  return a + b;
}

// Sin parametros y con retorno.
int obtenerNumero() {
  return 10;
}

// Funcion de una sola expresion.
int multiplicar(int a, int b) => a * b;

// Funcion que devuelve boolean.
bool esPar(int numero) {
  return numero % 2 == 0;
}

// Funcion que devuelve una lista.
List<int> obtenerNumeros() {
  return [1, 2, 3, 4, 5];
}

// Funcion que devuelve un Map.
Map<String, int> obtenerPersonas() {
  return {
    "Camilo": 20,
    "Alexis": 18
  };
}

// ==========================================================
// 11. PARAMETROS OPCIONALES
// ==========================================================

// PARAMETROS POSICIONALES OBLIGATORIOS.

void empleado1(String nombre, int id) {
  print("$nombre - $id");
}

// empleado1("Camilo", 123);

// PARAMETROS POSICIONALES OPCIONALES: []

void empleado2([
  String nombre = "Desconocido",
  int id = 999
]) {
  print("$nombre - $id");
}

// empleado2();
// empleado2("Camilo");
// empleado2("Camilo", 123);

// PARAMETROS OPCIONALES CON NOMBRE: {}

void empleado3({
  String nombre = "Desconocido",
  int id = 999
}) {
  print("$nombre - $id");
}

// empleado3();
// empleado3(id: 123);
// empleado3(nombre: "Camilo", id: 123);

// PARAMETRO OBLIGATORIO CON NOMBRE.

void empleado4({
  required String nombre,
  int id = 999
}) {
  print("$nombre - $id");
}

// empleado4(nombre: "Camilo");

// PARAMETRO POSICIONAL NULLABLE Y OPCIONAL.

void empleado5(String nombre, [String? apellido]) {
  print("$nombre ${apellido ?? 'Sin apellido'}");
}

// empleado5("Camilo");
// empleado5("Camilo", "Villarroel");

// PARAMETRO NULLABLE PERO OBLIGATORIO.

void empleado6(String nombre, String? apellido) {
  print("$nombre ${apellido ?? ''}");
}

// empleado6("Camilo", null);

// ==========================================================
// 12. DATETIME Y DURATION
// ==========================================================

void fechaActual() {
  print(DateTime.now());
}

// Recibe horas positivas o negativas.
void mostrarFechaDesplazada(int horas) {
  DateTime fecha = DateTime.now();

  print(fecha.add(Duration(hours: horas)));
}

// Igual que antes, pero devuelve el resultado.
DateTime obtenerFechaDesplazada(int horas) {
  return DateTime.now().add(Duration(hours: horas));
}

void fechas() {
  DateTime ahora = DateTime.now();

  DateTime fecha = DateTime(2026, 12, 25, 14, 30);

  print(ahora.year);
  print(ahora.month);
  print(ahora.day);
  print(ahora.hour);
  print(ahora.minute);
  print(ahora.second);
  print(ahora.weekday); // Lunes = 1, domingo = 7.

  // Sumar tiempo.
  print(ahora.add(Duration(hours: 5)));
  print(ahora.add(Duration(days: 3)));

  // Restar tiempo.
  print(ahora.subtract(Duration(hours: 2)));

  // Tambien podemos sumar cantidades negativas.
  print(ahora.add(Duration(hours: -2)));

  // Diferencia entre dos fechas.
  Duration diferencia = fecha.difference(ahora);

  print(diferencia.inDays);
  print(diferencia.inHours);
  print(diferencia.inMinutes);
  print(diferencia.inSeconds);

  // Comparaciones.
  print(fecha.isAfter(ahora));
  print(fecha.isBefore(ahora));
  print(fecha.isAtSameMomentAs(ahora));

  // Convertir String a fecha.
  DateTime otraFecha = DateTime.parse("2026-12-25");

  print(otraFecha);
}

// ==========================================================
// 13. CLASIFICAR TRIANGULOS
// ==========================================================

String tipoTriangulo(double a, double b, double c) {
  // Comprobar que sea un triangulo valido.
  if (a <= 0 ||
      b <= 0 ||
      c <= 0 ||
      a + b <= c ||
      a + c <= b ||
      b + c <= a) {
    return "No es un triangulo";
  }

  if (a == b && b == c) {
    return "Equilatero";
  } else if (a == b || a == c || b == c) {
    return "Isosceles";
  } else {
    return "Escaleno";
  }
}

// ==========================================================
// 14. ECUACION DE SEGUNDO GRADO
// ==========================================================

void ecuacionSegundoGrado(double a, double b, double c) {
  // ax^2 + bx + c = 0

  if (a == 0) {
    if (b != 0) {
      print("Solucion: ${-c / b}");
    } else if (c == 0) {
      print("Infinitas soluciones");
    } else {
      print("Sin solucion");
    }

    return;
  }

  double discriminante = b * b - 4 * a * c;

  if (discriminante < 0) {
    print("No existen raices reales");
  } else if (discriminante == 0) {
    double x = -b / (2 * a);

    print("Raiz unica: $x");
  } else {
    double x1 = (-b + sqrt(discriminante)) / (2 * a);
    double x2 = (-b - sqrt(discriminante)) / (2 * a);

    print("X1 = $x1");
    print("X2 = $x2");
  }
}

// ==========================================================
// 15. TABLAS DE MULTIPLICAR
// ==========================================================

void tablaMultiplicar(int numero) {
  for (int i = 1; i <= 10; i++) {
    print("$numero x $i = ${numero * i}");
  }
}

// Todas las tablas del 1 al 10.

void todasLasTablas() {
  for (int i = 1; i <= 10; i++) {
    print("TABLA DEL $i");

    for (int j = 1; j <= 10; j++) {
      print("$i x $j = ${i * j}");
    }
  }
}

// ==========================================================
// 16. SUMA DE LOS N PRIMEROS NATURALES
// ==========================================================

int sumaNaturales(int n) {
  int suma = 0;

  for (int i = 1; i <= n; i++) {
    suma += i;
  }

  return suma;
}

// sumaNaturales(5) = 1 + 2 + 3 + 4 + 5 = 15.

// Alternativa matematica.

int sumaNaturalesFormula(int n) {
  return n * (n + 1) ~/ 2;
}

// ==========================================================
// 17. FACTORIAL
// ==========================================================

int factorial(int n) {
  if (n < 0) {
    throw ArgumentError("Numero negativo");
  }

  int resultado = 1;

  for (int i = 1; i <= n; i++) {
    resultado *= i;
  }

  return resultado;
}

// factorial(5) = 5 * 4 * 3 * 2 * 1 = 120.
// factorial(0) = 1.

// ==========================================================
// 18. MCD - ALGORITMO DE EUCLIDES
// ==========================================================

int mcd(int a, int b) {
  while (b != 0) {
    int resto = a % b;

    a = b;
    b = resto;
  }

  return a;
}

// Ejemplo: mcd(48, 18)
// 48 % 18 = 12
// 18 % 12 = 6
// 12 % 6 = 0
// Resultado: 6.

// Dart tambien incluye un metodo para hacerlo.

int mcdAlternativo(int a, int b) {
  return a.gcd(b);
}

// ==========================================================
// 19. COCIENTE Y RESTO MEDIANTE RESTAS
// ==========================================================

// Estos algoritmos trabajan con a >= 0 y b > 0.

int cociente(int a, int b) {
  if (a < 0 || b <= 0) {
    throw ArgumentError("Valores incorrectos");
  }

  int resultado = 0;

  while (a >= b) {
    a -= b;
    resultado++;
  }

  return resultado;
}

int restoDivision(int a, int b) {
  if (a < 0 || b <= 0) {
    throw ArgumentError("Valores incorrectos");
  }

  while (a >= b) {
    a -= b;
  }

  return a;
}

// Cociente de 17 / 5 = 3.
// Resto de 17 / 5 = 2.

// Alternativa utilizando operadores de Dart.

int cocienteDirecto(int a, int b) {
  return a ~/ b;
}

int restoDirecto(int a, int b) {
  return a % b;
}

// Devolver ambos resultados con una lista.

List<int> divisionLista(int a, int b) {
  return [a ~/ b, a % b];
}

// Devolver ambos resultados con un Map.

Map<String, int> divisionMap(int a, int b) {
  return {
    "cociente": a ~/ b,
    "resto": a % b
  };
}

// Devolver ambos resultados con un record.

(int, int) divisionRecord(int a, int b) {
  return (a ~/ b, a % b);
}

/*
SRP: Single Responsibility Principle.
Principio de responsabilidad unica.

Una funcion deberia tener una responsabilidad bien definida.
Por eso podemos separar el calculo del cociente y del resto.
Tambien es valido agruparlos cuando forman una sola operacion.
*/

// ==========================================================
// 20. CONVERSION DE BASES - BINARIO, OCTAL, HEXADECIMAL
// ==========================================================

String convertirBase(int numero, [int base = 2]) {
  if (base < 2 || base > 16 || numero < 0) {
    throw ArgumentError("Numero o base incorrectos");
  }

  if (numero == 0) {
    return "0";
  }

  String digitos = "0123456789ABCDEF";
  String resultado = "";

  while (numero > 0) {
    int resto = numero % base;

    resultado = digitos[resto] + resultado;

    numero = numero ~/ base;
  }

  return resultado;
}

// convertirBase(10)     = 1010
// convertirBase(10, 8)  = 12
// convertirBase(255, 16) = FF

// Si solo piden bases hasta 8, limitar base a 8.

// ALTERNATIVA CON METODOS DE DART.

void conversionBases() {
  int numero = 255;

  print(numero.toRadixString(2));  // Binario.
  print(numero.toRadixString(8));  // Octal.
  print(numero.toRadixString(16)); // Hexadecimal.

  print(int.parse("1010", radix: 2)); // 10.
  print(int.parse("17", radix: 8));   // 15.
  print(int.parse("FF", radix: 16));  // 255.
}

// ==========================================================
// 21. NUMEROS PRIMOS
// ==========================================================

bool esPrimo(int n) {
  if (n < 2) {
    return false;
  }

  for (int i = 2; i < n; i++) {
    if (n % i == 0) {
      return false;
    }
  }

  return true;
}

// Version optimizada: solo hasta la raiz cuadrada.

bool esPrimoOptimizado(int n) {
  if (n < 2) {
    return false;
  }

  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) {
      return false;
    }
  }

  return true;
}

// Generar una lista de primos entre 1 y n.

List<int> listaPrimos(int n) {
  List<int> primos = [];

  for (int i = 2; i <= n; i++) {
    if (esPrimo(i)) {
      primos.add(i);
    }
  }

  return primos;
}

// ==========================================================
// 22. RECURSIVIDAD
// ==========================================================

/*
Una funcion recursiva se llama a si misma.

Necesita:

1. CASO BASE: condicion para terminar.
2. CASO RECURSIVO: llamada a si misma.
3. Acercarse al caso base en cada llamada.

Los siguientes ejemplos reciben numeros no negativos.
*/

// SUMA RECURSIVA.

int sumaRecursiva(int n) {
  if (n <= 0) {
    return 0;
  }

  return n + sumaRecursiva(n - 1);
}

// FACTORIAL RECURSIVO.

int factorialRecursivo(int n) {
  if (n < 0) {
    throw ArgumentError("Numero negativo");
  }

  if (n <= 1) {
    return 1;
  }

  return n * factorialRecursivo(n - 1);
}

// MCD RECURSIVO.

int mcdRecursivo(int a, int b) {
  if (b == 0) {
    return a;
  }

  return mcdRecursivo(b, a % b);
}

// COCIENTE RECURSIVO.

int cocienteRecursivo(int a, int b) {
  if (a < 0 || b <= 0) {
    throw ArgumentError("Valores incorrectos");
  }

  if (a < b) {
    return 0;
  }

  return 1 + cocienteRecursivo(a - b, b);
}

// RESTO RECURSIVO.

int restoRecursivo(int a, int b) {
  if (a < 0 || b <= 0) {
    throw ArgumentError("Valores incorrectos");
  }

  if (a < b) {
    return a;
  }

  return restoRecursivo(a - b, b);
}

// ==========================================================
// 23. FIBONACCI
// ==========================================================

// Serie: 0, 1, 1, 2, 3, 5, 8, 13, 21...

List<int> fibonacci(int n) {
  List<int> resultado = [];

  int a = 0;
  int b = 1;

  for (int i = 0; i < n; i++) {
    resultado.add(a);

    int siguiente = a + b;

    a = b;
    b = siguiente;
  }

  return resultado;
}

// Obtener un termino concreto de Fibonacci.
// El primer termino tiene indice 0.

int fibonacciRecursivo(int n) {
  if (n < 0) {
    throw ArgumentError("Numero negativo");
  }

  if (n <= 1) {
    return n;
  }

  return fibonacciRecursivo(n - 1) +
      fibonacciRecursivo(n - 2);
}

// ==========================================================
// 24. RANDOM Y DADOS - DART:MATH
// ==========================================================

void numerosAleatorios() {
  Random random = Random();

  // nextInt(n) genera entre 0 y n-1.

  print(random.nextInt(10));      // 0 a 9.
  print(random.nextInt(10) + 1);  // 1 a 10.
  print(random.nextInt(100) + 1); // 1 a 100.
  print(random.nextInt(6) + 1);   // Dado: 1 a 6.

  // Decimal entre 0.0 y 1.0, sin incluir 1.0.
  print(random.nextDouble());

  // Booleano aleatorio.
  print(random.nextBool());
}

// Numero aleatorio entre un minimo y un maximo incluidos.

int aleatorioEntre(int minimo, int maximo) {
  return Random().nextInt(maximo - minimo + 1) + minimo;
}

// Lanzamiento de dado.

int lanzarDado() {
  return Random().nextInt(6) + 1;
}

// FRECUENCIA DE RESULTADOS DE UN DADO.

void frecuenciaDado(int tiradas) {
  Random random = Random();

  List<int> frecuencia = [0, 0, 0, 0, 0, 0];

  for (int i = 0; i < tiradas; i++) {
    int dado = random.nextInt(6) + 1;

    frecuencia[dado - 1]++;
  }

  for (int i = 0; i < frecuencia.length; i++) {
    print("Cara ${i + 1}: ${frecuencia[i]} veces");
  }
}

// SIMULACION ESTADISTICA DE UN DADO PONDERADO.
// El 6 tiene triple probabilidad que cada otra cara.

void frecuenciaDadoPonderado(int tiradas) {
  Random random = Random();

  List<int> caras = [1, 2, 3, 4, 5, 6, 6, 6];

  List<int> frecuencia = List.filled(6, 0);

  for (int i = 0; i < tiradas; i++) {
    int dado = caras[random.nextInt(caras.length)];

    frecuencia[dado - 1]++;
  }

  for (int i = 0; i < frecuencia.length; i++) {
    print("Cara ${i + 1}: ${frecuencia[i]} veces");
  }
}

// ==========================================================
// 25. ADIVINAR UN NUMERO
// ==========================================================

void adivinarNumero() {
  int secreto = Random().nextInt(100) + 1;

  int numero;
  int intentos = 0;

  do {
    numero = inputInt("Adivina el numero: ");

    if (numero < 1 || numero > 100) {
      print("Introduce un numero entre 1 y 100");
      continue;
    }

    intentos++;

    if (numero > secreto) {
      print("Te pasaste");
    } else if (numero < secreto) {
      print("Te quedaste corto");
    }
  } while (numero != secreto);

  print("Acertaste en $intentos intentos");
}

/*
BUSQUEDA BINARIA:

Si el numero esta entre 1 y 100, empezar por 50.

Si es mayor, buscar entre 51 y 100.
Si es menor, buscar entre 1 y 49.

En cada intento se reduce el intervalo aproximadamente
a la mitad.
*/

// ==========================================================
// 26. LIST - LISTAS
// ==========================================================

void listas() {
  List<String> colores = ["rojo", "verde", "azul"];

  // Acceder mediante indice.
  print(colores[0]);

  // Modificar elemento.
  colores[0] = "amarillo";

  // Longitud.
  print(colores.length);

  // Comprobar si esta vacia.
  print(colores.isEmpty);
  print(colores.isNotEmpty);

  // Primer y ultimo elemento.
  print(colores.first);
  print(colores.last);

  // Anadir un elemento.
  colores.add("negro");

  // Anadir varios elementos.
  colores.addAll(["blanco", "rosa"]);

  // Insertar en una posicion.
  colores.insert(0, "morado");

  // Insertar varios elementos.
  colores.insertAll(1, ["naranja", "gris"]);

  // Buscar si existe.
  print(colores.contains("verde"));

  // Posicion de un elemento.
  print(colores.indexOf("verde"));

  // Si no existe, indexOf devuelve -1.
  print(colores.indexOf("inexistente"));

  // Ultima aparicion.
  print(colores.lastIndexOf("verde"));

  // Eliminar por valor.
  colores.remove("verde");

  // Eliminar por indice.
  colores.removeAt(0);

  // Eliminar el ultimo.
  colores.removeLast();

  // Ordenar alfabeticamente.
  colores.sort();

  // Invertir el orden.
  List<String> invertida = colores.reversed.toList();

  print(invertida);

  // Extraer una sublista.
  // El indice final NO se incluye.
  print(colores.sublist(0, 2));

  // Unir todos los elementos en un String.
  print(colores.join(", "));

  // Recorrer con forEach.
  colores.forEach((color) {
    print(color);
  });

  // Recorrer con indice.
  for (int i = 0; i < colores.length; i++) {
    print("$i - ${colores[i]}");
  }

  // Evitar duplicados.
  if (!colores.contains("rojo")) {
    colores.add("rojo");
  }

  // Eliminar todos los elementos.
  colores.clear();

  // Crear lista rellena con un valor.
  List<int> ceros = List.filled(10, 0);

  // Crear lista rellena y de longitud modificable.
  List<int> numeros = List.filled(5, 0, growable: true);

  numeros.add(10);

  print(ceros);
  print(numeros);

  // Crear lista a partir de sus indices.
  List<int> naturales = List.generate(5, (i) => i + 1);

  print(naturales); // [1, 2, 3, 4, 5]
}

// EJERCICIO DIAS DE LA SEMANA.

void diasSemana() {
  List<String> dias = [
    "Lunes",
    "Martes",
    "Miercoles",
    "Jueves",
    "Viernes"
  ];

  dias.addAll(["Sabado", "Domingo"]);

  dias.forEach((dia) {
    print(dia);
  });
}

// ==========================================================
// 27. MAP - CLAVE Y VALOR
// ==========================================================

void mapas() {
  Map<String, int> personas = {
    "Camilo": 20,
    "Alexis": 18
  };

  // Acceder por clave.
  print(personas["Camilo"]);

  // Anadir una pareja clave-valor.
  personas["Pepe"] = 30;

  // Modificar un valor existente.
  personas["Camilo"] = 21;

  // Anadir varios elementos.
  personas.addAll({
    "Ana": 25,
    "Maria": 22
  });

  // Comprobar si existe una clave.
  print(personas.containsKey("Camilo"));

  // Comprobar si existe un valor.
  print(personas.containsValue(25));

  // Anadir solamente si la clave no existe.
  personas.putIfAbsent("Camilo", () => 99);

  // Camilo sigue teniendo 21.

  // Eliminar por clave.
  personas.remove("Pepe");

  // Numero de parejas clave-valor.
  print(personas.length);

  print(personas.isEmpty);
  print(personas.isNotEmpty);

  // Obtener todas las claves.
  print(personas.keys);

  // Obtener todos los valores.
  print(personas.values);

  // Obtener parejas clave-valor.
  print(personas.entries);

  // Recorrer todo con forEach.
  personas.forEach((nombre, edad) {
    print("$nombre tiene $edad anyos");
  });

  // Recorrer solo claves.
  for (String nombre in personas.keys) {
    print(nombre);
  }

  // Recorrer solo valores.
  for (int edad in personas.values) {
    print(edad);
  }

  // Recorrer claves y valores con entries.
  for (var entrada in personas.entries) {
    print("${entrada.key}: ${entrada.value}");
  }

  // Acceder a una clave que no existe devuelve null.
  int? edad = personas["Inexistente"];

  print(edad ?? "No encontrado");

  // Convertir claves y valores a listas.
  List<String> nombres = personas.keys.toList();
  List<int> edades = personas.values.toList();

  print(nombres);
  print(edades);

  // Vaciar Map.
  personas.clear();
}

// MAP CON VALORES NULLABLE.

void mapNullable() {
  Map<String, int?> edades = {
    "Camilo": 20,
    "Alexis": null,
    "Pepe": 25
  };

  edades.forEach((nombre, edad) {
    print("$nombre: ${edad ?? 'Desconocida'}");
  });
}

// ==========================================================
// 28. SET - CONJUNTOS SIN DUPLICADOS
// ==========================================================

void conjuntos() {
  Set<int> numeros = {1, 2, 3};

  numeros.add(4);
  numeros.add(4); // No se repite.

  numeros.addAll([5, 6]);

  numeros.remove(1);

  print(numeros.contains(2));
  print(numeros.length);
  print(numeros.isEmpty);
  print(numeros.isNotEmpty);

  Set<int> a = {1, 2, 3};
  Set<int> b = {3, 4, 5};

  // Union: todos los elementos.
  print(a.union(b)); // {1, 2, 3, 4, 5}

  // Interseccion: elementos en comun.
  print(a.intersection(b)); // {3}

  // Diferencia: elementos de A que no estan en B.
  print(a.difference(b)); // {1, 2}

  // Eliminar duplicados de una lista.
  List<int> lista = [1, 1, 2, 3, 3];

  List<int> sinDuplicados = lista.toSet().toList();

  print(sinDuplicados);

  // Set vacio.
  Set<String> colores = <String>{};

  colores.add("rojo");

  colores.clear();

  // CUIDADO:
  // var vacio = {}; crea un Map, NO un Set.
}

// ==========================================================
// 29. ENUM - ENUMERACIONES
// ==========================================================

// Los enum se declaran fuera del main y de las funciones.

enum ColorArcoiris {
  rojo,
  naranja,
  amarillo,
  verde,
  azul,
  indigo,
  violeta
}

void enumeraciones() {
  ColorArcoiris color = ColorArcoiris.rojo;

  // Mostrar todos los valores.
  print(ColorArcoiris.values);

  // Acceder por indice.
  print(ColorArcoiris.values[0]);

  // Acceder por nombre.
  print(ColorArcoiris.values.byName("verde"));

  // Obtener nombre e indice.
  print(color.name);
  print(color.index);

  // Recorrer un enum.
  for (ColorArcoiris c in ColorArcoiris.values) {
    print("${c.index}: ${c.name}");
  }

  // Gestionar un valor que no existe.
  try {
    ColorArcoiris otro =
        ColorArcoiris.values.byName("negro");

    print(otro);
  } on ArgumentError {
    print("El color no existe");
  } finally {
    print("Fin de la busqueda");
  }
}

// ==========================================================
// 30. RECORD - REGISTROS
// ==========================================================

// Requiere Dart 3 o superior.

void registros() {
  // Record posicional.
  (String, int) persona = ("Camilo", 20);

  print(persona.$1);
  print(persona.$2);

  // Record con campos nombrados.
  var empleado = (nombre: "Alexis", id: 123);

  print(empleado.nombre);
  print(empleado.id);

  // Desestructurar.
  var (nombre, edad) = persona;

  print(nombre);
  print(edad);

  // Obtener dos valores de una funcion.
  var division = divisionRecord(17, 5);

  print("Cociente: ${division.$1}");
  print("Resto: ${division.$2}");
}

// ==========================================================
// 31. ESTADISTICAS - TEMPERATURAS
// ==========================================================

double temperaturaMaxima(List<double> temperaturas) {
  double maxima = temperaturas.first;

  for (double temperatura in temperaturas) {
    if (temperatura > maxima) {
      maxima = temperatura;
    }
  }

  return maxima;
}

double temperaturaMinima(List<double> temperaturas) {
  double minima = temperaturas.first;

  for (double temperatura in temperaturas) {
    if (temperatura < minima) {
      minima = temperatura;
    }
  }

  return minima;
}

double temperaturaMedia(List<double> temperaturas) {
  double suma = 0;

  for (double temperatura in temperaturas) {
    suma += temperatura;
  }

  return suma / temperaturas.length;
}

// Las tres funciones anteriores necesitan listas no vacias.

// TEMPERATURAS UTILIZANDO MAP PARA CONSERVAR EL DIA.

void estadisticasTemperaturas() {
  Map<String, double> temperaturas = {
    "Lunes": 20.5,
    "Martes": 25.0,
    "Miercoles": 18.0,
    "Jueves": 23.0,
    "Viernes": 27.5,
    "Sabado": 22.0,
    "Domingo": 19.5
  };

  mostrarTemperaturaMaxima(temperaturas);
  mostrarTemperaturaMinima(temperaturas);
  mostrarTemperaturaMedia(temperaturas);
}

void mostrarTemperaturaMaxima(
    Map<String, double> temperaturas) {

  if (temperaturas.isEmpty) {
    print("No hay temperaturas");
    return;
  }

  double maxima = temperaturas.values.first;

  for (double temperatura in temperaturas.values) {
    if (temperatura > maxima) {
      maxima = temperatura;
    }
  }

  // Segundo recorrido para mostrar todos los dias
  // que coincidan con la temperatura maxima.

  temperaturas.forEach((dia, temperatura) {
    if (temperatura == maxima) {
      print("Maxima: $dia - $temperatura");
    }
  });
}

void mostrarTemperaturaMinima(
    Map<String, double> temperaturas) {

  if (temperaturas.isEmpty) {
    print("No hay temperaturas");
    return;
  }

  double minima = temperaturas.values.first;

  for (double temperatura in temperaturas.values) {
    if (temperatura < minima) {
      minima = temperatura;
    }
  }

  temperaturas.forEach((dia, temperatura) {
    if (temperatura == minima) {
      print("Minima: $dia - $temperatura");
    }
  });
}

void mostrarTemperaturaMedia(
    Map<String, double> temperaturas) {

  if (temperaturas.isEmpty) {
    print("No hay temperaturas");
    return;
  }

  double suma = 0;

  for (double temperatura in temperaturas.values) {
    suma += temperatura;
  }

  double media = suma / temperaturas.length;

  print("Media: ${media.toStringAsFixed(2)}");
}

// ==========================================================
// 32. STRING Y SUS METODOS
// ==========================================================

void strings() {
  String frase = "Hola mundo";

  // Longitud.
  print(frase.length);

  // Mayusculas y minusculas.
  print(frase.toUpperCase());
  print(frase.toLowerCase());

  // Obtener caracter por indice.
  print(frase[0]);

  // Extraer una parte.
  print(frase.substring(0, 4)); // Hola.
  print(frase.substring(5));    // mundo.

  // Buscar una subcadena.
  print(frase.contains("mundo"));

  // Primera posicion.
  print(frase.indexOf("o")); // 1

  // Ultima posicion.
  print(frase.lastIndexOf("o")); // 9

  // Si no se encuentra devuelve -1.

  // Comprobar principio y final.
  print(frase.startsWith("Hola"));
  print(frase.endsWith("mundo"));

  // Reemplazar todas las apariciones.
  print(frase.replaceAll("mundo", "Camilo"));

  // Reemplazar solo la primera.
  print(frase.replaceFirst("o", "X"));

  // Eliminar espacios del principio y final.
  print("   Hola   ".trim());

  // Eliminar espacios de los extremos individualmente.
  print("   Hola   ".trimLeft());
  print("   Hola   ".trimRight());

  // Eliminar todos los espacios.
  print(frase.replaceAll(" ", ""));

  // Separar palabras.
  List<String> palabras = frase.split(" ");

  print(palabras); // [Hola, mundo]

  // Separar caracteres.
  List<String> caracteres = frase.split("");

  print(caracteres);

  // Unir una lista en un String.
  print(palabras.join("-")); // Hola-mundo.

  // Comprobar si esta vacio.
  print(frase.isEmpty);
  print(frase.isNotEmpty);

  // Rellenar caracteres a la izquierda o derecha.
  print("5".padLeft(3, "0")); // 005.
  print("5".padRight(3, "0")); // 500.

  // Interpolacion.
  int numero = 10;

  print("Numero: $numero");
  print("Doble: ${numero * 2}");

  // Concatenacion.
  print("Numero: " + numero.toString());

  // Repetir un String.
  print("Hola " * 3);

  // String multilinea.
  String multilinea = """
Primera linea
Segunda linea
Tercera linea
""";

  print(multilinea);

  // Caracteres especiales.
  print("Hola\nMundo"); // Salto de linea.
  print("Hola\tMundo"); // Tabulacion.

  // Raw string: no interpreta las barras.
  print(r"Hola\nMundo");
}

// COMPROBAR MAYUSCULAS Y MINUSCULAS.

void comprobarMayusculas(String texto) {
  if (texto.toUpperCase() == texto.toLowerCase()) {
    print("No contiene letras con distincion de caso");
  } else if (texto == texto.toUpperCase()) {
    print("Todo en mayusculas");
  } else if (texto == texto.toLowerCase()) {
    print("Todo en minusculas");
  } else {
    print("Mezcla mayusculas y minusculas");
  }
}

// ==========================================================
// 33. PARSE Y CONVERSIONES DE TIPOS
// ==========================================================

void conversiones() {
  // STRING A INT.
  int entero = int.parse("123");

  // STRING A DOUBLE.
  double decimal = double.parse("3.14");

  // STRING A BOOL.
  bool booleano = bool.parse("true");

  // NUM puede devolver int o double.
  num numero = num.parse("5.5");

  print(entero);
  print(decimal);
  print(booleano);
  print(numero);

  // TRYPARSE: devuelve null si no puede convertir.
  int? resultado = int.tryParse("Hola");

  double? resultado2 = double.tryParse("3.14");

  bool? resultado3 = bool.tryParse("true");

  print(resultado);
  print(resultado2);
  print(resultado3);

  // Cualquier tipo a String usando toString.
  int edad = 20;
  double precio = 15.50;
  bool activo = true;

  List<int> lista = [1, 2, 3];
  Map<String, int> mapa = {"Camilo": 20};
  Set<int> conjunto = {1, 2, 3};

  ColorArcoiris color = ColorArcoiris.verde;

  print("Edad: " + edad.toString());
  print("Precio: " + precio.toString());
  print("Activo: " + activo.toString());
  print("Lista: " + lista.toString());
  print("Map: " + mapa.toString());
  print("Set: " + conjunto.toString());
  print("Enum: " + color.toString());

  // Nombre del enum sin el nombre de la clase.
  print(color.name);

  // String a Enum.
  ColorArcoiris otroColor =
      ColorArcoiris.values.byName("verde");

  print(otroColor);

  // FORMATOS DE DECIMALES.

  double pi = 3.14159265;

  print(pi.toStringAsFixed(2));       // 3.14
  print(pi.toStringAsFixed(4));       // 3.1416
  print(pi.toStringAsPrecision(3));   // 3.14
  print(pi.toStringAsExponential(2)); // 3.14e+0

  // STRING A LISTA.

  String texto = "rojo,verde,azul";

  List<String> colores = texto.split(",");

  print(colores);

  // String con numeros a lista de enteros.
  List<int> numeros = "1,2,3,4"
      .split(",")
      .map((elemento) => int.parse(elemento))
      .toList();

  print(numeros);

  // STRING A SET.

  Set<String> setColores =
      "rojo,verde,rojo".split(",").toSet();

  print(setColores);

  // LIST Y MAP NO TIENEN UN parse() GENERAL.
  // Podemos utilizar JSON con dart:convert.

  String textoJSON = '{"Camilo":20,"Alexis":18}';

  Map<String, int> mapaConvertido =
      Map<String, int>.from(jsonDecode(textoJSON));

  print(mapaConvertido);

  // JSON a lista.
  List<int> listaConvertida =
      List<int>.from(jsonDecode("[1,2,3]"));

  print(listaConvertida);

  // Map y List a JSON.
  print(jsonEncode(mapa));
  print(jsonEncode(lista));

  // Set a JSON: convertir primero a List.
  print(jsonEncode(conjunto.toList()));
}

// ==========================================================
// 34. INVERTIR PALABRAS Y CARACTERES
// ==========================================================

// "Hola mundo" -> "mundo Hola"

String invertirPalabras(String frase) {
  return frase
      .trim()
      .split(RegExp(r'\s+'))
      .reversed
      .join(" ");
}

// "Hola mundo" -> "odnum aloH"

String invertirCaracteres(String frase) {
  return frase.split("").reversed.join("");
}

// VERSION MANUAL CON BUCLE.

String invertirManual(String frase) {
  String resultado = "";

  for (int i = frase.length - 1; i >= 0; i--) {
    resultado += frase[i];
  }

  return resultado;
}

// ==========================================================
// 35. PALINDROMOS
// ==========================================================

// Un palindromo se lee igual en ambos sentidos.

bool esPalindromo(String frase) {
  frase = frase.toLowerCase();

  // Eliminar espacios.
  frase = frase.replaceAll(" ", "");

  // Eliminar tildes comunes.
  frase = frase
      .replaceAll("á", "a")
      .replaceAll("é", "e")
      .replaceAll("í", "i")
      .replaceAll("ó", "o")
      .replaceAll("ú", "u")
      .replaceAll("ü", "u");

  // Eliminar signos y cualquier otro caracter
  // que no sea una letra contemplada o un numero.
  frase = frase.replaceAll(RegExp(r'[^a-zñ0-9]'), "");

  if (frase.isEmpty) {
    return false;
  }

  String invertida = frase.split("").reversed.join("");

  return frase == invertida;
}

// esPalindromo("Dabale arroz a la zorra el abad")
// Resultado: true.

// ==========================================================
// 36. BUSCAR SUBCADENAS
// ==========================================================

void buscarSubcadena(String frase, String subcadena) {
  if (frase.contains(subcadena)) {
    print("La subcadena existe");

    print("Primera posicion: ${frase.indexOf(subcadena)}");

    print("Ultima posicion: ${frase.lastIndexOf(subcadena)}");
  } else {
    print("La subcadena no existe");
  }
}

// Busqueda sin distinguir mayusculas.

bool buscarSinMayusculas(String frase, String subcadena) {
  return frase
      .toLowerCase()
      .contains(subcadena.toLowerCase());
}

// ==========================================================
// 37. EXPRESIONES REGULARES - REGEXP
// ==========================================================

/*
SIMBOLOS IMPORTANTES:

^           Inicio del String.
$           Final del String.
.           Cualquier caracter (excepto salto de linea).
\.          Punto literal.
\d          Digito del 0 al 9.
\D          Caracter que no sea digito.
\w          Letra ASCII, numero o guion bajo.
\s          Espacio en blanco.
\S          Caracter que no sea espacio en blanco.

[abc]       Una a, b o c.
[a-z]       Una letra minuscula ASCII.
[A-Z]       Una letra mayuscula ASCII.
[0-9]       Un numero.
[a-zA-Z]    Una letra ASCII.
[^0-9]      Un caracter que no sea un numero.

*           Cero o mas repeticiones.
+           Una o mas repeticiones.
?           Cero o una repeticion.

{3}         Exactamente 3 repeticiones.
{2,5}       Entre 2 y 5 repeticiones.
{3,}        Tres o mas repeticiones.

|           OR.
()          Agrupar.

IMPORTANTE:

Usar r delante del String para crear un RAW STRING.

RegExp(r'^\d{8}[A-Z]$');

Asi no tenemos que duplicar las barras invertidas.
*/

void expresionesRegulares() {
  RegExp regex = RegExp(r'^[0-9]+$');

  print(regex.hasMatch("1234")); // true
  print(regex.hasMatch("12AB")); // false

  // Exactamente 9 numeros.
  RegExp telefono = RegExp(r'^\d{9}$');

  print(telefono.hasMatch("123456789"));

  // No distinguir mayusculas y minusculas.
  RegExp letras = RegExp(
    r'^[a-z]+$',
    caseSensitive: false
  );

  print(letras.hasMatch("HOLA"));

  // Buscar la primera coincidencia.
  RegExp numeros = RegExp(r'\d+');

  RegExpMatch? coincidencia =
      numeros.firstMatch("Tengo 123 cosas");

  print(coincidencia?.group(0)); // 123.

  // Obtener todas las coincidencias.
  for (var match in numeros.allMatches("1, 22, 333")) {
    print(match.group(0));
  }
}

// ==========================================================
// 38. VALIDAR COLOR RGB HEXADECIMAL
// ==========================================================

// Validos: #4F6, #982A3B.
// Invalidos: red, 987s, 882244.

bool validarColorRGB(String color) {
  RegExp regex = RegExp(
    r'^#([0-9a-fA-F]{3}|[0-9a-fA-F]{6})$'
  );

  return regex.hasMatch(color);
}

// ==========================================================
// 39. VALIDAR URL
// ==========================================================

// Validacion sencilla para URLs HTTP y HTTPS.
// No pretende cubrir todos los formatos posibles de URI.

bool validarURL(String url) {
  RegExp regex = RegExp(
    r'^https?://([a-zA-Z0-9-]+\.)+[a-zA-Z]{2,}(:[0-9]+)?([/?#]\S*)?$'
  );

  return regex.hasMatch(url);
}

// Ejemplos validos:
// https://google.com
// http://www.ejemplo.es
// https://ejemplo.com:8080/productos?id=1

// Alternativa utilizando Uri.tryParse.

bool validarURLConURI(String texto) {
  if (RegExp(r'\s').hasMatch(texto)) {
    return false;
  }

  Uri? uri = Uri.tryParse(texto);

  return uri != null &&
      (uri.scheme == "http" || uri.scheme == "https") &&
      uri.host.isNotEmpty;
}

// ==========================================================
// 40. VALIDAR EMAIL
// ==========================================================

// Validacion de formato basico de un correo electronico.

bool validarEmail(String email) {
  RegExp regex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
  );

  return regex.hasMatch(email);
}

// validarEmail("usuario@ejemplo.com") -> true.
// validarEmail("usuario.com") -> false.

// No comprueba que la direccion exista realmente.

// ==========================================================
// 41. VALIDAR DNI ESPANOL
// ==========================================================

bool validarDNI(String dni) {
  // Normalizar la entrada.
  dni = dni.trim().toUpperCase();

  // Comprobar que tenga 8 numeros y una letra.
  RegExp formato = RegExp(r'^[0-9]{8}[A-Z]$');

  if (!formato.hasMatch(dni)) {
    return false;
  }

  // Tabla oficial de letras.
  String letras = "TRWAGMYFPDXBNJZSQVHLCKE";

  // Obtener la parte numerica.
  int numero = int.parse(dni.substring(0, 8));

  // Obtener la letra introducida.
  String letra = dni.substring(8);

  // La letra correcta se obtiene con el resto entre 23.
  String letraCorrecta = letras[numero % 23];

  return letra == letraCorrecta;
}

// Obtener la letra de un DNI.

String obtenerLetraDNI(int numero) {
  if (numero < 0 || numero > 99999999) {
    throw ArgumentError("Numero de DNI incorrecto");
  }

  String letras = "TRWAGMYFPDXBNJZSQVHLCKE";

  return letras[numero % 23];
}

// ==========================================================
// 42. MENU REUTILIZABLE
// ==========================================================

// Similar al COMMON de las relaciones de ejercicios.

int menu(String texto, int minimo, int maximo) {
  int opcion;

  do {
    print(texto);

    opcion = inputInt("Introduce una opcion: ");

    if (opcion < minimo || opcion > maximo) {
      print("Opcion incorrecta");
    }
  } while (opcion < minimo || opcion > maximo);

  return opcion;
}

// ESTRUCTURA GENERAL DE UN MENU.

void ejemploMenu() {
  int opcion;

  do {
    opcion = menu("""
1. Opcion 1
2. Opcion 2
3. Salir
""", 1, 3);

    switch (opcion) {
      case 1:
        print("Elegiste la opcion 1");
        break;

      case 2:
        print("Elegiste la opcion 2");
        break;

      case 3:
        print("Saliendo...");
        break;
    }
  } while (opcion != 3);
}

// ==========================================================
// 43. MENU DE LISTAS - COLORES
// ==========================================================

void menuColores() {
  List<String> colores = ["rojo", "verde", "azul"];

  int opcion;

  do {
    opcion = menu("""
=========== MENU COLORES ===========

1. Incluir color
2. Eliminar color
3. Buscar color
4. Mostrar colores
5. Salir
""", 1, 5);

    switch (opcion) {
      case 1:
        String color =
            inputString("Introduce el color: ").toLowerCase();

        if (colores.contains(color)) {
          print("El color ya existe");
        } else {
          colores.add(color);
          print("Color anadido");
        }
        break;

      case 2:
        String color =
            inputString("Color a eliminar: ").toLowerCase();

        if (colores.contains(color)) {
          colores.remove(color);
          print("Color eliminado");
        } else {
          print("El color no existe");
        }
        break;

      case 3:
        String color =
            inputString("Color a buscar: ").toLowerCase();

        int posicion = colores.indexOf(color);

        if (posicion != -1) {
          print("Encontrado en posicion $posicion");
        } else {
          print("No encontrado");
        }
        break;

      case 4:
        if (colores.isEmpty) {
          print("La lista esta vacia");
        } else {
          colores.forEach((color) {
            print(color);
          });

          print("Total: ${colores.length}");
        }
        break;

      case 5:
        print("Saliendo...");
        break;
    }
  } while (opcion != 5);
}

// ==========================================================
// 44. MENU DE MAPAS - GRUPO WHATSAPP
// ==========================================================

void menuWhatsapp() {
  Map<String, String> grupo = {
    "Pepe": "111111111",
    "Maria": "222222222",
    "Ana": "333333333"
  };

  int opcion;

  do {
    opcion = menu("""
=========== MENU WHATSAPP ===========

1. Incluir persona
2. Eliminar persona
3. Buscar persona
4. Mostrar componentes
5. Salir
""", 1, 5);

    switch (opcion) {
      case 1:
        String nombre = inputString("Nombre: ");

        if (grupo.containsKey(nombre)) {
          print("La persona ya existe");
        } else {
          String telefono = inputString("Telefono: ");

          grupo.putIfAbsent(nombre, () => telefono);

          print("Persona anadida");
        }
        break;

      case 2:
        String nombre = inputString("Nombre a eliminar: ");

        if (grupo.containsKey(nombre)) {
          grupo.remove(nombre);
          print("Persona eliminada");
        } else {
          print("No existe");
        }
        break;

      case 3:
        String nombre = inputString("Nombre a buscar: ");

        if (grupo.containsKey(nombre)) {
          print("$nombre: ${grupo[nombre]}");
        } else {
          print("No encontrado");
        }
        break;

      case 4:
        if (grupo.isEmpty) {
          print("El grupo esta vacio");
        } else {
          grupo.forEach((nombre, telefono) {
            print("$nombre: $telefono");
          });

          print("Total: ${grupo.length}");
        }
        break;

      case 5:
        print("Saliendo...");
        break;
    }
  } while (opcion != 5);
}

// ==========================================================
// 45. LIBRERIAS PROPIAS - IMPORT
// ==========================================================

/*

ARCHIVO: common.dart
----------------------------------------------

import 'dart:io';

int inputInt(String mensaje) {
  while (true) {
    stdout.write(mensaje);

    try {
      return int.parse(stdin.readLineSync() ?? "");
    } on FormatException {
      print("Introduce un numero valido");
    }
  }
}


ARCHIVO: programa.dart
----------------------------------------------

import 'common.dart';

void main() {
  int numero = inputInt("Introduce un numero: ");

  print(numero);
}


ARCHIVO: validaciones.dart
----------------------------------------------

bool validarEmail(String email) {
  return RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$'
  ).hasMatch(email);
}

// Tambien incluir validarDNI, validarURL y validarColorRGB.


ARCHIVO: programa.dart
----------------------------------------------

import 'validaciones.dart';

void main() {
  print(validarEmail("usuario@ejemplo.com"));
}


IMPORTAR SOLAMENTE UNA FUNCION:

import 'validaciones.dart' show validarDNI;


IMPORTAR EXCEPTO UNA FUNCION:

import 'validaciones.dart' hide validarEmail;


IMPORTAR CON ALIAS:

import 'validaciones.dart' as validaciones;

void main() {
  print(validaciones.validarDNI("12345678Z"));
}


IMPORTAR DESDE OTRA CARPETA:

import '../common.dart';
import 'librerias/validaciones.dart';


IMPORTANTE:

Las librerias de funciones no necesitan main().
El archivo ejecutable si necesita main().

*/

// ==========================================================
// 46. URI - RELACION 3 EJERCICIO 15
// ==========================================================

void ejemploURI() {
  String texto =
      "https://www.ejemplo.com:8080/productos?id=5&color=rojo#inicio";

  // Convertir String a Uri.
  Uri uri = Uri.parse(texto);

  // Mostrar URI completa.
  print(uri);

  // PROTOCOLO.
  print(uri.scheme); // https

  // HOST.
  print(uri.host); // www.ejemplo.com

  // PUERTO.
  print(uri.port); // 8080

  // RUTA.
  print(uri.path); // /productos

  // FRAGMENTO.
  print(uri.fragment); // inicio

  // ORIGEN.
  print(uri.origin); // https://www.ejemplo.com:8080

  // PARAMETROS COMO STRING.
  print(uri.query); // id=5&color=rojo

  // PARAMETROS COMO MAP.
  print(uri.queryParameters); // {id: 5, color: rojo}

  // Obtener un parametro especifico.
  print(uri.queryParameters["id"]); // 5

  // Todos los valores de parametros repetidos.
  print(uri.queryParametersAll);

  // Segmentos de la ruta.
  print(uri.pathSegments);

  // Otros metodos y propiedades.
  print(uri.hasScheme);
  print(uri.hasAuthority);
  print(uri.hasQuery);
  print(uri.hasFragment);
  print(uri.isAbsolute);
  print(uri.authority);

  // Recorrer los parametros.
  uri.queryParameters.forEach((clave, valor) {
    print("$clave: $valor");
  });

  // Decodificar URI.
  String codificada =
      "https://ejemplo.com/hola%20mundo";

  print(Uri.decodeFull(codificada));

  // Codificar una URI completa.
  print(Uri.encodeFull("https://ejemplo.com/hola mundo"));

  // Codificar solamente un componente.
  String componente = Uri.encodeComponent("Hola mundo");

  print(componente); // Hola%20mundo

  // Decodificar un componente.
  print(Uri.decodeComponent(componente));

  // CONSTRUIR UNA URI DESDE CERO.

  Uri nuevaURI = Uri(
    scheme: "https",
    host: "www.ejemplo.com",
    port: 8080,
    path: "/productos",
    queryParameters: {
      "id": "5",
      "color": "rojo"
    },
    fragment: "inicio"
  );

  print(nuevaURI);

  // OTRA FORMA DE CONSTRUIR UNA URL HTTPS.

  Uri https = Uri.https(
    "www.ejemplo.com",
    "/buscar",
    {"q": "Dart"}
  );

  print(https);

  // Construir una URL HTTP.

  Uri http = Uri.http(
    "www.ejemplo.com",
    "/productos",
    {"id": "5"}
  );

  print(http);

  // Modificar una URI existente.

  Uri modificada = nuevaURI.replace(
    path: "/usuarios",
    queryParameters: {"id": "20"}
  );

  print(modificada);

  // URI con otro esquema: mailto.

  Uri correo = Uri(
    scheme: "mailto",
    path: "usuario@ejemplo.com"
  );

  print(correo);

  // URI telefonica.

  Uri telefono = Uri(
    scheme: "tel",
    path: "123456789"
  );

  print(telefono);

  // CUIDADO:
  // origin solo es apropiado para esquemas HTTP/HTTPS
  // con un host valido.

  // Uri.tryParse devuelve null si no se puede interpretar.

  Uri? resultado = Uri.tryParse("https://ejemplo.com");

  print(resultado);
}

// ==========================================================
// 47. ERRORES TIPICOS DE EXAMEN
// ==========================================================

/*

1. DIVISION ENTERA

int resultado = 10 / 3;   // ERROR.
int resultado = 10 ~/ 3;  // CORRECTO.

------------------------------------------------------------

2. COMPARAR Y ASIGNAR

=   Asignar.
==  Comparar.

if (numero == 5) {
  print("Es cinco");
}

------------------------------------------------------------

3. INDICES DE LISTAS

List<int> lista = [1, 2, 3];

lista[0] -> 1
lista[1] -> 2
lista[2] -> 3
lista[3] -> ERROR

for (int i = 0; i < lista.length; i++)

NO usar i <= lista.length.

------------------------------------------------------------

4. STDIN DEVUELVE STRING NULLABLE

String? texto = stdin.readLineSync();

int numero = int.parse(stdin.readLineSync()!);

Mejor utilizar try-catch o tryParse.

------------------------------------------------------------

5. ACUMULADORES

Suma: inicializar en 0.
Factorial y multiplicacion: inicializar en 1.

------------------------------------------------------------

6. RETURN Y PRINT NO SON LO MISMO

int sumar(int a, int b) {
  return a + b;
}

void sumar(int a, int b) {
  print(a + b);
}

------------------------------------------------------------

7. RECURSIVIDAD SIN CASO BASE

int factorial(int n) {
  if (n <= 1) {
    return 1;
  }

  return n * factorial(n - 1);
}

Sin caso base se puede producir StackOverflowError.

------------------------------------------------------------

8. MAP DEVUELVE UN VALOR NULLABLE

Map<String, int> mapa = {"Camilo": 20};

int? edad = mapa["Camilo"];

int edadSegura = mapa["Camilo"] ?? 0;

------------------------------------------------------------

9. LIST.REMOVE Y LIST.REMOVEAT

lista.remove(5);    // Elimina el valor 5.
lista.removeAt(5);  // Elimina el indice 5.

------------------------------------------------------------

10. RANDOM

Random().nextInt(6);     // 0 a 5.
Random().nextInt(6) + 1; // 1 a 6.

------------------------------------------------------------

11. PARAMETROS OPCIONALES

[] -> Posicionales opcionales.
{} -> Opcionales con nombre.
?  -> Puede ser null.

------------------------------------------------------------

12. CONST Y FINAL

const: se conoce el valor al compilar.
final: se asigna una vez, incluso durante la ejecucion.

------------------------------------------------------------

13. LIST, MAP Y SET

List: ordenada, permite repetidos, acceso por indice.
Map: clave y valor, no permite claves repetidas.
Set: no permite elementos repetidos.

------------------------------------------------------------

14. TRYPARSE Y PARSE

int.parse("hola");    // Lanza excepcion.
int.tryParse("hola"); // Devuelve null.

------------------------------------------------------------

15. CONCATENAR TIPOS DIFERENTES

"Numero: " + 5;            // ERROR.
"Numero: " + 5.toString(); // CORRECTO.
"Numero: ${5}";            // CORRECTO.

------------------------------------------------------------

16. METODOS DE STRING

String es inmutable.

String nombre = "camilo";

nombre.toUpperCase();

El nombre sigue siendo "camilo".

CORRECTO:

nombre = nombre.toUpperCase();

------------------------------------------------------------

17. PROPIEDADES VS METODOS

lista.length       // Sin parentesis.
lista.isEmpty      // Sin parentesis.
lista.isNotEmpty   // Sin parentesis.
mapa.keys          // Sin parentesis.
mapa.values        // Sin parentesis.
mapa.entries       // Sin parentesis.
lista.reversed     // Sin parentesis.

lista.add(5)       // Con parentesis.
lista.clear()      // Con parentesis.
lista.sort()       // Con parentesis.
lista.contains(5)  // Con parentesis.

------------------------------------------------------------

18. REGEXP

RegExp(r'^\d{8}[A-Z]$');

^ y $ permiten comprobar la cadena completa.
Sin ellos podria coincidir solamente una parte.

------------------------------------------------------------

19. LISTAS Y MAPAS VACIOS

List<int> numeros = [];
Map<String, int> mapa = {};
Set<int> conjunto = <int>{};

No utilizar .first o .last en una lista vacia.

------------------------------------------------------------

20. METODOS QUE DEVUELVEN ITERABLE

lista.reversed.toList();
mapa.keys.toList();
mapa.values.toList();

------------------------------------------------------------

21. LIBRERIAS IMPORTANTES

import 'dart:io';      // Consola.
import 'dart:math';    // Random, sqrt, pow, max, min.
import 'dart:convert'; // JSON.

dart:core viene importada automaticamente.

------------------------------------------------------------

22. EJECUTAR DESDE TERMINAL

dart run chuleta.dart

Si stdin no funciona en la consola de depuracion de VS Code:

Settings -> Dart: CLI Console -> terminal

============================================================
                   FIN DE LA CHULETONGA
============================================================

*/