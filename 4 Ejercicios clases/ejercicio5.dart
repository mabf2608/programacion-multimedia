/*
  5.- Define una clase Vector utilizando para ello la clase Punto:
        ● un vector queda definido por dos puntos: inicio y fin
        ● debe poder trasladarse en vertical, horizontal y en la cota (trasladando cada uno de
        sus puntos)
        ● debe poder calcularse el producto de un escalar por un vector
        ● debe poderse sumar con otro vector
        ● debe poderse calcular el producto vectorial (solo si tienes formación matemática)
*/

import "ejercicio4.dart";

class Vector {
  Punto inicio = Punto(0, 0, 0);
  Punto fin = Punto(0, 0, 0);

  Vector(Punto inicio, Punto fin) {
    this.inicio = inicio;
    this.fin = fin;
  }

  
}
