/*
  18.- Vamos a continuar con el ejercicio 8. Probaremos todas las posibilidades: colores sin #, con más dígitos, con menos, con caracteres no contemplados, etc…Para ello crearemos un group() con todas las pruebas unitarias relativas a esa función de validación. Ejecutemos el test con todas las posibilidades
*/

import 'package:ejercicio18/ejercicio18.dart';
import 'package:test/test.dart';

void main() {
  group('Validaciones RGB', () {
    test("Color válido en mayúsculas", () {
      expect(validacionRGB('#FF0000'), true);
    });

    test("Color válido en minúsculas", () {
      expect(validacionRGB('#ff0000'), true);
    });

    test("Color válido en combinando mayúsculas y minúsculas", () {
      expect(validacionRGB('#Ff00Aa'), true);
    });

    test('Color válido de tres dígitos', () {
      expect(validacionRGB('#F0A'), true);
    });

    test('Color no válido de dos dígitos', () {
      expect(validacionRGB('#FA'), false);
    });

    test('Color no válido de cuatro dígitos', () {
      expect(validacionRGB('#F0AB'), false);
    });

    test("Color no válido sin #", () {
      expect(validacionRGB('FF0000'), false);
    });

    test("Color no válido con más de 6 dígitos", () {
      expect(validacionRGB('#1234567'), false);
    });

    test("Color no válido con menos de 6 dígitos", () {
      expect(validacionRGB('#12345'), false);
    });

    test("Color no válido con letras no Hexadecimales", () {
      expect(validacionRGB('#GH1234'), false);
    });

    test("Color no válido con caracteres especiales", () {
      expect(validacionRGB('#12@456'), false);
    });
  });
}
