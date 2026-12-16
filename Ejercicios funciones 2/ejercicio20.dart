/*
  20.- Investiga qué son las funciones sin nombre y como se declaran y utilizan en Dart. Haz un programa que pruebe cada uno de los siguientes tipos:
      1. Función sin nombre asignada a una variable:
      2. Función sin nombre dentro de una función de orden superior (como forEach)
      3. Función con la sintaxis de flecha (=>) para funciones de una sola línea
      4. Función como argumento de otra función
      5. Función dentro de un map
*/

//3.
double precioConIVA(precio) => precio + (precio * 0.21);

//4.
double procesarPrecio(double precio, double Function(double) operacion) {
  return operacion(precio);
}

void main() {
  //1.
  var suma = (double a, double b) {
    return a + b;
  };

  //2.
  double total = 0;

  List<double> precios = [23.52, 12.41, 345.64, 267.85, 100];
  precios.forEach((precio) {
    total = suma(total, precio);
  });

  print('Precio total sin IVA: ${total.toStringAsFixed(2)}');

  //4.
  double totalConIVA = 0;

  precios.forEach((precio) {
    totalConIVA = suma(totalConIVA, procesarPrecio(precio, precioConIVA));
  });

  print('Precio total con IVA: ${totalConIVA.toStringAsFixed(2)}');

  //5.
  List<double> preciosRebajados = precios.map((precio) {
    return precio * 0.90;
  }).toList();

  print('Precios rebajados: ${preciosRebajados}');
}
