//Miguel Ángel Bonilla Fernández 2º DAM

/*
Crea una librería en un archivo llamado utilidades_texto.dart que contenga las siguientes
funciones:

  1. esMatriculaValida(String matricula): Utiliza expresiones regulares (RegExp) para devolver true
  si la cadena cumple el formato de matrícula española moderna: 4 dígitos seguidos de un
  espacio o guion opcional y 3 letras mayúsculas. Ejemplo válido: "1234 BCD" o "1234-BCD".

  2. analizarFrase(String frase): Devuelve un Record (o un Map<String, dynamic>) que contenga:
    • La frase con las palabras en orden inverso (ej. "Hola mundo Dart" \(\rightarrow \) "Dart
    mundo Hola").
    • Un booleano que indique si la frase es un palíndromo (ignorando espacios y
    mayúsculas/minúsculas).
    
Importa esta librería en tu archivo principal ejercicio3.dart y demuestra su funcionamiento
con casos válidos e inválidos.
*/

import 'utilidades_texto.dart';

void main() {
  List<String> matriculas = [
    "1234 BCD",
    "6734-FXG",
    "9085WYZ",
    "254ZZZ",
    "12-ZA",
    "12345 ZMN",
    "1234 AUQA",
  ];

  print("\nPruebas esMatriculaValida: ");
  matriculas.forEach((matricula) {
    print(esMatriculaValida(matricula));
  });

  print("\nPruebas analizarFrase: ");
  String frase = "Dabale arroz a la zorra el abad";
  print(analizarFrase(frase));
  frase = "Hola esto es una prueba";
  print(analizarFrase(frase));
}
