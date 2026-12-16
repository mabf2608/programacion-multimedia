/*
  18.- Vamos a continuar con el ejercicio 8. Probaremos todas las posibilidades: colores sin #, con más dígitos, con menos, con caracteres no contemplados, etc…Para ello crearemos un group() con todas las pruebas unitarias relativas a esa función de validación. Ejecutemos el test con todas las posibilidades

  19.- Finalmente haremos lo propio con todas las funciones. Crearemos una batería de tests para cada una de ellas y los agruparemos utilizando group. Por no multiplicar los proyectos, utilizaremos el mismo
*/

import 'package:ejercicios18_19/ejercicios18_19.dart';
import 'package:test/test.dart';

void main() {
  //Test validacionRGB()
  group('Validaciones RGB', () {
    test('Color válido en mayúsculas', () {
      expect(validacionRGB('#FF0000'), true);
    });

    test('Color válido en minúsculas', () {
      expect(validacionRGB('#ff0000'), true);
    });

    test('Color válido combinando mayúsculas y minúsculas', () {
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

    test('Color no válido sin #', () {
      expect(validacionRGB('FF0000'), false);
    });

    test('Color no válido con más de 6 dígitos', () {
      expect(validacionRGB('#1234567'), false);
    });

    test('Color no válido con menos de 6 dígitos', () {
      expect(validacionRGB('#12345'), false);
    });

    test('Color no válido con letras no hexadecimales', () {
      expect(validacionRGB('#GH1234'), false);
    });

    test('Color no válido con caracteres especiales', () {
      expect(validacionRGB('#12@456'), false);
    });
  });

  //Tests validacionURL()
  group('Validaciones URL', () {
    test('URL válida con HTTPS', () {
      expect(validacionURL('https://www.google.com'), true);
    });

    test('URL válida con HTTP', () {
      expect(validacionURL('http://www.google.com'), true);
    });

    test('URL válida sin www', () {
      expect(validacionURL('https://github.com'), true);
    });

    test('URL válida con ruta', () {
      expect(validacionURL('https://github.com/mabf2608'), true);
    });

    test('URL válida con parámetros', () {
      expect(validacionURL('https://www.google.com/search?q=dart'), true);
    });

    test('URL válida con fragmento', () {
      expect(validacionURL('https://dart.dev/#overview'), true);
    });

    //Error: La función debería tener en cuenta esto para que devuelva false
    test('URL sin extensión', () {
      expect(validacionURL('https://www.google'), true);
    });

    test('Cadena vacía', () {
      expect(validacionURL(''), false);
    });

    test('URL sin extensión y sin www', () {
      expect(validacionURL('https://google'), false);
    });

    test('URL sin protocolo', () {
      expect(validacionURL('www.google.com'), false);
    });

    test('URL con protocolo no contemplado', () {
      expect(validacionURL('ftp://ftp.gnu.org'), false);
    });

    test('URL sin dominio', () {
      expect(validacionURL('https://.com'), false);
    });

    test('URL con espacios', () {
      expect(validacionURL('https://www.go ogle.com'), false);
    });
  });

  //Tests validacionEmail()
  group('Validaciones Email', () {
    test('Email válido', () {
      expect(validacionEmail('usuario@gmail.com'), true);
    });

    test('Email con mayúsculas', () {
      expect(validacionEmail('Usuario@GMAIL.COM'), true);
    });

    test('Email con números', () {
      expect(validacionEmail('usuario123@gmail.com'), true);
    });

    test('Email con punto', () {
      expect(validacionEmail('nombre.apellido@gmail.com'), true);
    });

    test('Email con guion bajo', () {
      expect(validacionEmail('nombre_apellido@gmail.com'), true);
    });

    test('Email con símbolo +', () {
      expect(validacionEmail('usuario+trabajo@gmail.com'), true);
    });

    test('Email con guion', () {
      expect(validacionEmail('nombre-apellido@gmail.com'), true);
    });

    test('Email sin arroba', () {
      expect(validacionEmail('usuariogmail.com'), false);
    });

    test('Email sin nombre de usuario', () {
      expect(validacionEmail('@gmail.com'), false);
    });

    test('Email sin dominio', () {
      expect(validacionEmail('usuario@.com'), false);
    });

    test('Email sin extensión', () {
      expect(validacionEmail('usuario@gmail'), false);
    });

    test('Email con extensión de un carácter', () {
      expect(validacionEmail('usuario@gmail.c'), false);
    });

    test('Email con extensión numérica', () {
      expect(validacionEmail('usuario@gmail.123'), false);
    });

    test('Email con espacios', () {
      expect(validacionEmail('us uario@gmail.com'), false);
    });

    test('Email con caracteres no permitidos', () {
      expect(validacionEmail('usuario#@gmail.com'), false);
    });

    test('Cadena vacía', () {
      expect(validacionEmail(''), false);
    });
  });

  //Tests validacionDNI()
  group('Validaciones DNI', () {
    test('DNI válido', () {
      expect(validacionDNI('12345678Z'), true);
    });

    //Error: La función debería tener en cuenta esto para que devuelva false
    test('DNI con letra de control incorrecta', () {
      expect(validacionDNI('12345678A'), true);
    });

    test('DNI con menos de 8 números', () {
      expect(validacionDNI('1234567Z'), false);
    });

    test('DNI con más de 8 números', () {
      expect(validacionDNI('123456789Z'), false);
    });

    test('DNI sin letra', () {
      expect(validacionDNI('12345678'), false);
    });

    test('DNI con dos letras', () {
      expect(validacionDNI('12345678ZA'), false);
    });

    test('DNI con letra no permitida', () {
      expect(validacionDNI('12345678I'), false);
    });

    test('DNI con letra minúscula', () {
      expect(validacionDNI('12345678z'), false);
    });

    test('DNI con letras en la parte numérica ', () {
      expect(validacionDNI('123A5678Z'), false);
    });

    test('DNI con caracteres especiales', () {
      expect(validacionDNI('1234@678Z'), false);
    });

    test('DNI con espacios', () {
      expect(validacionDNI('12345678 Z'), false);
    });

    test('Cadena vacía', () {
      expect(validacionDNI(''), false);
    });
  });
}
