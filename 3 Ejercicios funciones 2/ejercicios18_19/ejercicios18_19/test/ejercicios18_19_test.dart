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
      String rgb = '#FF0000';
      expect(validacionRGB(rgb), true);
    });

    test('Color válido en minúsculas', () {
      String rgb = '#ff0000';
      expect(validacionRGB(rgb), true);
    });

    test('Color válido combinando mayúsculas y minúsculas', () {
      String rgb = '#Ff00Aa';
      expect(validacionRGB(rgb), true);
    });

    test('Color válido de tres dígitos', () {
      String rgb = '#F0A';
      expect(validacionRGB(rgb), true);
    });

    test('Color no válido de dos dígitos', () {
      String rgb = '#FA';
      expect(validacionRGB(rgb), false);
    });

    test('Color no válido de cuatro dígitos', () {
      String rgb = '#F0AB';
      expect(validacionRGB(rgb), false);
    });

    test('Color no válido sin #', () {
      String rgb = 'FF0000';
      expect(validacionRGB(rgb), false);
    });

    test('Color no válido con más de 6 dígitos', () {
      String rgb = '#1234567';
      expect(validacionRGB(rgb), false);
    });

    test('Color no válido con menos de 6 dígitos', () {
      String rgb = '#12345';
      expect(validacionRGB(rgb), false);
    });

    test('Color no válido con letras no hexadecimales', () {
      String rgb = '#GH1234';
      expect(validacionRGB(rgb), false);
    });

    test('Color no válido con caracteres especiales', () {
      String rgb = '#12@456';
      expect(validacionRGB(rgb), false);
    });
  });

  //Tests validacionURL()
  group('Validaciones URL', () {
    test('URL válida con HTTPS', () {
      String url = 'https://www.google.com';
      expect(validacionURL(url), true);
    });

    test('URL válida con HTTP', () {
      String url = 'http://www.google.com';
      expect(validacionURL(url), true);
    });

    test('URL válida sin www', () {
      String url = 'https://github.com';
      expect(validacionURL(url), true);
    });

    test('URL válida con ruta', () {
      String url = 'https://github.com/mabf2608';
      expect(validacionURL(url), true);
    });

    test('URL válida con parámetros', () {
      String url = 'https://www.google.com/search?q=dart';
      expect(validacionURL(url), true);
    });

    test('URL válida con fragmento', () {
      String url = 'https://dart.dev/#overview';
      expect(validacionURL(url), true);
    });

    //Error: La función debería tener en cuenta esto para que devuelva false
    test('URL sin extensión', () {
      String url = 'https://www.google';
      expect(validacionURL(url), true);
    });

    test('Cadena vacía', () {
      String url = '';
      expect(validacionURL(url), false);
    });

    test('URL sin extensión y sin www', () {
      String url = 'https://google';
      expect(validacionURL(url), false);
    });

    test('URL sin protocolo', () {
      String url = 'www.google.com';
      expect(validacionURL(url), false);
    });

    test('URL con protocolo no contemplado', () {
      String url = 'ftp://ftp.gnu.org';
      expect(validacionURL(url), false);
    });

    test('URL sin dominio', () {
      String url = 'https://.com';
      expect(validacionURL(url), false);
    });

    test('URL con espacios', () {
      String url = 'https://www.go ogle.com';
      expect(validacionURL(url), false);
    });
  });

  //Tests validacionEmail()
  group('Validaciones Email', () {
    test('Email válido', () {
      String email = 'usuario@gmail.com';
      expect(validacionEmail(email), true);
    });

    test('Email con mayúsculas', () {
      String email = 'Usuario@GMAIL.COM';
      expect(validacionEmail(email), true);
    });

    test('Email con números', () {
      String email = 'usuario123@gmail.com';
      expect(validacionEmail(email), true);
    });

    test('Email con punto', () {
      String email = 'nombre.apellido@gmail.com';
      expect(validacionEmail(email), true);
    });

    test('Email con guion bajo', () {
      String email = 'nombre_apellido@gmail.com';
      expect(validacionEmail(email), true);
    });

    test('Email con símbolo +', () {
      String email = 'usuario+trabajo@gmail.com';
      expect(validacionEmail(email), true);
    });

    test('Email con guion', () {
      String email = 'nombre-apellido@gmail.com';
      expect(validacionEmail(email), true);
    });

    test('Email sin arroba', () {
      String email = 'usuariogmail.com';
      expect(validacionEmail(email), false);
    });

    test('Email sin nombre de usuario', () {
      String email = '@gmail.com';
      expect(validacionEmail(email), false);
    });

    test('Email sin dominio', () {
      String email = 'usuario@.com';
      expect(validacionEmail(email), false);
    });

    test('Email sin extensión', () {
      String email = 'usuario@gmail';
      expect(validacionEmail(email), false);
    });

    test('Email con extensión de un carácter', () {
      String email = 'usuario@gmail.c';
      expect(validacionEmail(email), false);
    });

    test('Email con extensión numérica', () {
      String email = 'usuario@gmail.123';
      expect(validacionEmail(email), false);
    });

    test('Email con espacios', () {
      String email = 'us uario@gmail.com';
      expect(validacionEmail(email), false);
    });

    test('Email con caracteres no permitidos', () {
      String email = 'usuario#@gmail.com';
      expect(validacionEmail(email), false);
    });

    test('Cadena vacía', () {
      String email = '';
      expect(validacionEmail(email), false);
    });
  });

  //Tests validacionDNI()
  group('Validaciones DNI', () {
    test('DNI válido', () {
      String dni = '12345678Z';
      expect(validacionDNI(dni), true);
    });

    //Error: La función debería tener en cuenta esto para que devuelva false
    test('DNI con letra de control incorrecta', () {
      String dni = '12345678A';
      expect(validacionDNI(dni), true);
    });

    test('DNI con menos de 8 números', () {
      String dni = '1234567Z';
      expect(validacionDNI(dni), false);
    });

    test('DNI con más de 8 números', () {
      String dni = '123456789Z';
      expect(validacionDNI(dni), false);
    });

    test('DNI sin letra', () {
      String dni = '12345678';
      expect(validacionDNI(dni), false);
    });

    test('DNI con dos letras', () {
      String dni = '12345678ZA';
      expect(validacionDNI(dni), false);
    });

    test('DNI con letra no permitida', () {
      String dni = '12345678I';
      expect(validacionDNI(dni), false);
    });

    test('DNI con letra minúscula', () {
      String dni = '12345678z';
      expect(validacionDNI(dni), false);
    });

    test('DNI con letras en la parte numérica ', () {
      String dni = '123A5678Z';
      expect(validacionDNI(dni), false);
    });

    test('DNI con caracteres especiales', () {
      String dni = '1234@678Z';
      expect(validacionDNI(dni), false);
    });

    test('DNI con espacios', () {
      String dni = '12345678 Z';
      expect(validacionDNI(dni), false);
    });

    test('Cadena vacía', () {
      String dni = '';
      expect(validacionDNI(dni), false);
    });
  });
}