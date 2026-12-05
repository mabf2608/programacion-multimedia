//Miguel Ángel Bonilla Fernández 2º DAM

/*
Crea un programa en Dart (ejercicio1.dart) que solicite al usuario por consola un importe en
euros (double) y el código de una divisa destino (String: "USD" O "EUR").

  1. Utiliza stdin.readLineSync() y gestiona la lectura de forma segura ante posibles valores
  nulos.

  2. Si el usuario introduce un importe no numérico, vacío o negativo, el programa debe
  capturar el error mediante un bloque try-catch-finally mostrando un mensaje descriptivo y
  finalizando siempre con un aviso de "Operación terminada".

  3. Declara como constantes (const) las tasas de cambio (1 USD = 1.08, 1 GBP = 0.85, 1 JPY =
  162.5) y utiliza una estructura switch para calcular la conversión, mostrando el resultado
  redondeado a 2 decimales. Si el código de divisa no es válido, indícalo por pantalla.
*/

import 'dart:io';

String comprobarString(String? respuesta) {
  if (respuesta == null || respuesta.trim().isEmpty) {
    throw const FormatException("Cadena vacía o nula");
  }

  return respuesta.trim();
}

const double tasasUSD = 1.08;
const double tasasEUR = 1.00;

void main() {
  try {
    stdout.write("Introduce un importe en euros: ");
    String? respuesta = stdin.readLineSync();
    double importe = double.parse(comprobarString(respuesta));
    double importeCambiado = 0.0;

    if (importe <= 0) {
      throw Exception("El importe debe ser mayor que 0.");
    }

    stdout.write(
      "Introduce el código de la divisa (USD o EUR) a la que quieres cambiar: ",
    );
    respuesta = stdin.readLineSync();
    String divisa = comprobarString(respuesta).toUpperCase();

    List<String> divisas = ["USD", "EUR"];

    if (!divisas.contains(divisa)) {
      throw Exception(
        "La divisa introducida es errónea solo se admiten USD y EUR, vuelva a intentarlo",
      );
    }

    switch (divisa) {
      case "USD":
        importeCambiado = importe * tasasUSD;
      case "EUR":
        importeCambiado = importe * tasasEUR;
    }

    print(
      "Cambio realizado con éxito a $divisa: ${importeCambiado.toStringAsFixed(2)}",
    );
  } on FormatException catch (e) {
    print("Error de formato - $e");
  } catch (e) {
    print("Ha ocurrido un error inesperado - $e");
  } finally {
    print("Operación terminada.");
  }
}
