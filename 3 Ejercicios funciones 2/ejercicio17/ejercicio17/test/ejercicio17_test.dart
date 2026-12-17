/*
  17.- Siguiendo con esta forma de trabajar, vamos a crear un nuevo proyecto llamado
  proyecto_testing y vamos a crear tests unitarios de prueba para las funciones de
  validación de los ejercicios 9,10 y 11.
*/

import 'package:ejercicio17/ejercicio17.dart';
import 'package:test/test.dart';

void main() {
  test('Validacion de una URL correcta', () {
    expect(validacionURL("https://github.com"), true);
  });

  test('Validación de un e-mail correcto.', () {
    expect(validacionEmail("mabf2002@gmail.com"), true);
  });

  test('Validación de un DNI incorrecto.', () {
    expect(validacionDNI("1234568A"), false);
  });
}