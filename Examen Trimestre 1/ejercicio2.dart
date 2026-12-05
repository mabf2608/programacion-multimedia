//Miguel Ángel Bonilla Fernández 2º DAM

/*
Implementa las siguientes funciones en un mismo programa (ejercicio2.dart) y pruébalas
desde el main:

  1. generarEtiqueta: Recibe el nombre de un producto (obligatorio), su categoría (opcional
  posicional con valor por defecto "General") y un código de descuento (opcional posicional
  nullable String?). La función devolverá un String con el resumen del producto; si el
  descuento es null, indicará "Sin descuento".

  2. potenciaRecursiva: Función recursiva que reciba dos enteros positivos (base y exponente) y
  devuelva el resultado de elevar la base al exponente sin utilizar la librería dart:math.

  3. Función flecha y anónima: Declara una lista de precios (List<double>) y usa forEach junto
  con una función anónima o de flecha (=>) para imprimir cada precio con el 21% de IVA
  aplicado.

*/

String generarEtiqueta(
  String producto, [
  String categoria = "General",
  String? descuento,
]) {
  return "Nombre: $producto | Categoría: $categoria | Descuento: ${descuento ?? 'Sin descuento'}";
}

int potenciaRecursiva(int base, int exponente) {
  if (base <= 0 || exponente <= 0) {
    throw ArgumentError("Ambos números deben ser positivos mayores que 0.");
  }

  if (exponente == 1) {
    return base;
  }

  return potenciaRecursiva(base, exponente - 1) * base;
}

double precioConIVA(precio) => precio + (precio * 0.21);

void main() {
  //Prueba 1
  print("\nPruebas generarEtiqueta: ");
  print(generarEtiqueta("GTA VI", "Videojuego", null));
  print(generarEtiqueta("GTA VI"));
  print(generarEtiqueta("GTA VI", "Videojuego", "10 %"));

  //Prueba 2
  print("\nPruebas potenciaRecursiva: ");
  print(potenciaRecursiva(5, 3));
  print(potenciaRecursiva(2, 8));
  print(potenciaRecursiva(11, 2));

  print("\nListado de precios con IVA al 21%: ");

  List<double> precios = [23.52, 12.41, 345.64, 267.85, 100];

  precios.forEach((precio) {
    print(precioConIVA(precio).toStringAsFixed(2));
  });
}
