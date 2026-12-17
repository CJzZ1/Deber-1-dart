// ============================================================
// DEBER 1: DESARROLLAR ALGORITMOS CON LENGUAJE DART
// Instituto AITEC - Introduccion a las Aplicaciones Moviles
//
// Temas: variables, tipos de datos, null safety, funciones,
// condicionales, ciclos, clases, colecciones y asincronia.
// Ejecutar con: dart run deber_1.dart
// ============================================================

import 'dart:async';

void main() async {
  print('==============================================');
  print('       DEBER 1 - PRINCIPIOS DE DART');
  print('==============================================');

  ejemploVariables();
  ejemploOperacionesYCondicionales();
  ejemploCiclos();
  ejemploNullSafety();
  ejemploFunciones();
  ejemploClases();
  ejemploColecciones();

  print('\n--- 8. PROGRAMACION ASINCRONA ---');
  await ejemploAsincrono();

  print('\n==============================================');
  print('       FIN DEL DEBER 1');
  print('==============================================');
}

// 1. VARIABLES Y TIPOS DE DATOS
void ejemploVariables() {
  print('\n--- 1. VARIABLES Y TIPOS DE DATOS ---');

  String nombre = 'Carlos';
  int edad = 20;
  double promedio = 8.75;
  bool aprobado = true;

  var ciudad = 'Guayaquil';
  final institucion = 'AITEC';
  const materia = 'Introduccion a las Aplicaciones Moviles';

  print('Nombre: $nombre');
  print('Edad: $edad');
  print('Promedio: $promedio');
  print('Aprobado: $aprobado');
  print('Ciudad: $ciudad');
  print('Institucion: $institucion');
  print('Materia: $materia');
}

// 2. OPERACIONES MATEMATICAS Y CONDICIONALES
void ejemploOperacionesYCondicionales() {
  print('\n--- 2. OPERACIONES Y CONDICIONALES ---');

  double nota1 = 8.0;
  double nota2 = 9.0;
  double nota3 = 7.5;

  double promedio = (nota1 + nota2 + nota3) / 3;
  print('Promedio calculado: ${promedio.toStringAsFixed(2)}');

  if (promedio >= 7) {
    print('Resultado: aprobado');
  } else {
    print('Resultado: no aprobado');
  }
}

// 3. CICLOS
void ejemploCiclos() {
  print('\n--- 3. CICLOS ---');

  print('Conteo usando for:');
  for (int i = 1; i <= 5; i++) {
    print('Numero: $i');
  }

  print('Conteo usando while:');
  int contador = 3;
  while (contador >= 1) {
    print('Cuenta regresiva: $contador');
    contador--;
  }
}

// 4. NULL SAFETY
void ejemploNullSafety() {
  print('\n--- 4. NULL SAFETY ---');

  String? segundoNombre;
  print('Segundo nombre: ${segundoNombre ?? 'No registrado'}');

  String? correo;
  print('Cantidad de caracteres del correo: ${correo?.length ?? 0}');
}

// 5. FUNCIONES Y PARAMETROS CON NOMBRE
void ejemploFunciones() {
  print('\n--- 5. FUNCIONES ---');

  double resultado = calcularArea(base: 5, altura: 3);
  print('Area del rectangulo: $resultado');

  saludar(nombre: 'Andrea');
}

double calcularArea({required double base, required double altura}) {
  return base * altura;
}

void saludar({required String nombre}) {
  print('Hola, $nombre. Bienvenido al ejercicio de Dart.');
}

// 6. CLASES Y OBJETOS
void ejemploClases() {
  print('\n--- 6. CLASES Y OBJETOS ---');

  final producto = Producto(
    nombre: 'Teclado',
    precio: 25.50,
    cantidad: 2,
  );

  print('Producto: ${producto.nombre}');
  print('Precio: \$${producto.precio}');
  print('Cantidad: ${producto.cantidad}');
  print('Total: \$${producto.total}');
}

class Producto {
  final String nombre;
  final double precio;
  final int cantidad;

  Producto({
    required this.nombre,
    required this.precio,
    required this.cantidad,
  });

  double get total => precio * cantidad;
}

// 7. COLECCIONES: LIST, MAP Y SET
void ejemploColecciones() {
  print('\n--- 7. COLECCIONES ---');

  List<int> notas = [8, 9, 7, 10, 6];

  print('Lista de notas: $notas');

  List<int> notasAprobadas = notas.where((nota) => nota >= 7).toList();
  print('Notas aprobadas: $notasAprobadas');

  int suma = notas.fold(0, (acumulado, nota) => acumulado + nota);
  double promedio = suma / notas.length;
  print('Promedio de notas: ${promedio.toStringAsFixed(2)}');

  Map<String, String> estudiante = {
    'nombre': 'Andrea',
    'curso': 'Dart',
  };
  print('Datos del estudiante: $estudiante');

  Set<String> materias = {'Dart', 'Matematicas', 'Dart'};
  print('Materias sin repetir: $materias');
}

// 8. PROGRAMACION ASINCRONA: FUTURE, ASYNC Y AWAIT
Future<void> ejemploAsincrono() async {
  print('Consultando informacion...');

  try {
    String mensaje = await obtenerMensaje();
    print(mensaje);
  } catch (error) {
    print('Ocurrio un error: $error');
  }
}

Future<String> obtenerMensaje() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Consulta completada correctamente.';
}
