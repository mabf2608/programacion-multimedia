/*
  4.- Define una clase Punto. Un punto tiene tres coordenadas espaciales (x, y, z) que lo definen. Además debe tener:
        ● el método constructor
        ● un método que permita la traslación en el valor de x (horizontal)
        ● otro que permita la traslación en el valor de y (vertical)
        ● otro que permita la traslación en el valor de z (cota)
        ● un método toString que lo muestre de la siguiente forma: (x, y, z)
*/

class Punto {
  int x = 0;
  int y = 0;
  int z = 0;

  Punto(int x, int y, int z) {
    this.x = x;
    this.y = y;
    this.z = z;
  }

  void traslacionX(int x) => this.x += x;
  void traslacionY(int y) => this.y += y;
  void traslacionZ(int z) => this.z += z;

  @override
  String toString() => "(${this.x}, ${this.y}, ${this.z})";
}
