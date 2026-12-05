//Miguel Ángel Bonilla Fernández 2º DAM

bool esMatriculaValida(String matricula) {
  /*
    La parte [ -]{1} se deja así y no [ -]? porque es opcional poner uno u otro, no ambos.
  */
  RegExp mat = RegExp(r"^[0-9]{4}[ -]{1}[ABCDEFGHIJKLMNÑOPQRSTUVWXYZ]{3}$");
  return mat.hasMatch(matricula);
}

(String, dynamic) analizarFrase(String frase) {
  /*
    He quitado espacios y lo he puesto en minúsculas para que sea lo más acertado posible
    y así me aseguro de que funciona correctamente.
  */
  String aux = frase.toLowerCase().replaceAll(" ", "");
  bool esPalindromo = true;

  try {
    if (frase.trim().isEmpty) {
      throw const FormatException("Entrada nula.");
    }

    frase = frase.split(" ").reversed.join(" ");

    if (aux == aux.split("").reversed.join("")) {
      esPalindromo = true;
    } else {
      esPalindromo = false;
    }
  } on FormatException catch (e) {
    print("Error de formato: $e");
  } catch (e) {
    print("Ha ocurrido otro error inesperado: $e");
  }

  return (frase, esPalindromo);
}
