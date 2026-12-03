/* 
  13.- Investiga las funciones que se pueden utilizar en el manejo de una lista: isEmpty, add, addAll, length, removeAt, clear, indexOf, sort… y construye un programa que defina una lista inicial de colores:

    List<String> colores = ["rojo","verde","azul"];

  A partir de ahí, muestre el siguiente menú de operaciones:
    1. incluir color
    2. eliminar color
    3. buscar color
    4. mostrar lista de colores
    5. salir
    
  El usuario entrará en un bucle del que se sale pulsando la opción 5. En cualquier otro caso, efectuará la operación elegida. 
  
  Prueba a incluir, eliminar colores, y visualiza la evolución de la lista. ¿Qué ocurriría si incluimos dos veces el mismo color?¿Se puede considerar esto un comportamiento erróneo? De ser así, ¿cómo lo solucionarías?
*/

/*
  Respuesta - Que luego al buscar el indice del color con indexOf devuelve el primer valor que encuentre y lo mismo estamos buscando el que está más adelante. Se puede considerar como un error pero se puede controlar si usamos contains antes de usar add en el case 1.
*/

import 'dart:io';

String comprobarString(String? respuesta) {
  if (respuesta == null || respuesta.trim().isEmpty) {
    throw const FormatException("Cadena vacía o nula");
  }

  return respuesta.trim();
}

void main() {
  List<String> colores = ["rojo", "verde", "azul"];
  bool seguir = true;
  String color;

  print("----------------------------------------------");
  print("-     Bienvenido/a: GESTIÓN DE UNA LISTA     -");
  print("----------------------------------------------");

  while (seguir) {
    try {
      print("1. Incluir color.");
      print("2. Eliminar color.");
      print("3. Buscar color.");
      print("4. Mostrar lista de colores.");
      print("5. Salir.");
      print("----------------------------------------------");

      stdout.write("Introduce una opción: ");
      String? respuesta = stdin.readLineSync();
      int opcion = int.parse(comprobarString(respuesta));

      switch (opcion) {
        case 1:
          stdout.write("Introduce el color que quieras añadir: ");
          respuesta = stdin.readLineSync();
          color = comprobarString(respuesta).toLowerCase();

          if (colores.contains(color)) {
            print(
              "Este color ya se encuentra dentro de la lista, prueba con otro.",
            );
          } else {
            colores.add(color);
          }
          print("----------------------------------------------");

        case 2:
          stdout.write("Introduce el color que quieras eliminar: ");
          respuesta = stdin.readLineSync();
          color = comprobarString(respuesta).toLowerCase();

          int indiceColor = colores.indexOf(color);

          if (indiceColor != -1) {
            colores.removeAt(indiceColor);
          } else {
            print(
              "El color no existe dentro de la lista, vuelve a intentarlo.",
            );
          }
          print("----------------------------------------------");

        case 3:
          stdout.write("Introduce el color que quieras buscar: ");
          respuesta = stdin.readLineSync();
          color = comprobarString(respuesta).toLowerCase();

          if (colores.contains(color)) {
            print(
              "El color $color se encuentra en el índice ${colores.indexOf(color)}",
            );
          } else {
            print(
              "El color no existe dentro de la lista, vuelve a intentarlo.",
            );
          }
          print("----------------------------------------------");

        case 4:
          if (colores.isEmpty) {
            print(
              "La lista se encuenta vacía actualmente, introduce algún valor primero",
            );
          } else {
            int indice = 0;
            for (String c in colores) {
              print("[$indice] $c");
              indice++;
            }
          }
          print("----------------------------------------------");

        case 5:
          print("Cerrando el programa...");
          seguir = false;
          
        default:
          print("Opción inválida, vuelva a intentarlo...");
          print("----------------------------------------------");
      }
    } on FormatException catch (e) {
      print("Error de formato: $e");
    } catch (e) {
      print("Ha ocurrido un error inesperado: $e");
    }
  }
}
