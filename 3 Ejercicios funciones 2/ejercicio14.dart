/* 
  14.- Haremos lo mismo con las funciones aplicables a un Map: isEmpty, isNotEmpty, containsKey, remove, putIfAbsent, y los atributos entries, values, keys, length. y el siguiente Map inicial:
    Map<String,String> grupo Whatsapp = { "Pepe": "111111111", "María":"222222222", "Ana":"3333333"}
    1. incluir persona
    2. eliminar persona
    3. buscar persona
    4. mostrar componentes grupo
    5. salir
*/

import 'dart:io';

import 'ejercicio13.dart' show comprobarString;

void main() {
  Map<String, String> grupoWhatsapp = {
    "Pepe": "111111111",
    "María": "222222222",
    "Ana": "3333333",
  };
  bool seguir = true;
  String persona;
  String telefono;

  print("----------------------------------------------");
  print("-      Bienvenido/a: GESTIÓN DE UN MAPA      -");
  print("----------------------------------------------");

  while (seguir) {
    try {
      print("1. Incluir persona.");
      print("2. Eliminar persona.");
      print("3. Buscar persona.");
      print("4. Mostrar mapa del grupo.");
      print("5. Salir.");
      print("----------------------------------------------");

      stdout.write("Introduce una opción: ");
      String? respuesta = stdin.readLineSync();
      int opcion = int.parse(comprobarString(respuesta));

      switch (opcion) {
        case 1:
          stdout.write(
            "Introduce el nombre de la persona que quieras añadir: ",
          );
          respuesta = stdin.readLineSync();
          persona = comprobarString(respuesta);

          stdout.write(
            "Introduce el teléfono de la persona que quieras añadir: ",
          );
          respuesta = stdin.readLineSync();
          telefono = comprobarString(respuesta);

          if (grupoWhatsapp.containsKey(persona)) {
            print(
              "La persona $persona ya existe, inténtalo de nuevo con otra persona."
            );
          } else {
            grupoWhatsapp.putIfAbsent(persona, () => telefono);
            print("Persona añadida correctamente.");
          }
          print("----------------------------------------------");

        case 2:
          stdout.write(
            "Introduce el nombre de la persona que quieras eliminar: ",
          );
          respuesta = stdin.readLineSync();
          persona = comprobarString(respuesta);

          if (grupoWhatsapp.containsKey(persona)) {
            grupoWhatsapp.remove(persona);
            print(
              "La persona ha sido eliminada del mapa correctamente.",
            );
          } else {
            print(
              "La persona no existe dentro del mapa, vuelve a intentarlo."
            );
          }
          print("----------------------------------------------");

        case 3:
          stdout.write("Introduce la persona que quieras buscar: ");
          respuesta = stdin.readLineSync();
          persona = comprobarString(respuesta);

          if (grupoWhatsapp.containsKey(persona)) {
            print(
              "La persona $persona se encuentra en el mapa y su número es ${grupoWhatsapp[persona]}"
            );
          } else {
            print(
              "La persona no existe dentro del mapa, vuelve a intentarlo."
            );
          }
          print("----------------------------------------------");

        case 4:
          if (grupoWhatsapp.isEmpty) {
            print(
              "El mapa se encuentra vacío actualmente, introduce algún valor primero"
            );
          } else {
            for (var entrada in grupoWhatsapp.entries) {
              print("[${entrada.key}] ${entrada.value}");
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
