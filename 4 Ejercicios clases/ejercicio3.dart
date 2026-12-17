/*
  3.- Vamos a crear una clase BanderaFranjas con los siguientes atributos:
        ● horizontal/vertical según sea la orientación de las franjas
        ● la lista de franjas de colores que la define
        ● nombre de país u organización (podría ser nulo)
    - Vamos a crear para ella:
        ● un método constructor
        ● un método que muestre la bandera por pantalla con el nombre de los colores en franjas
        ● un método que compare dos banderas y diga si son idénticas. Investiga el uso de mapEquals() ¿qué necesitamos instalar?
        ● un método que compare dos banderas y diga si tiene las mismas franjas en diferente orientación
        ● un método que invierta el orden de los colores
        ● un método que invierta la orientación de las franjas
*/

import "dart:io";
import "common.dart";

class BanderaFranjas {
  bool isHorizontal = true;
  List<String> colores = [];
  String? paisOrg;

  BanderaFranjas(bool isHorizontal, List<String> colores, String? paisOrg) {
    this.isHorizontal = isHorizontal;
    this.colores = colores;
    this.paisOrg = paisOrg;
  }

  //Mostrar la bandera
  void mostrarBandera() {
    if (this.colores.isEmpty) {
      print("La bandera no tiene colores definidos.");
    } else {
      if (this.isHorizontal) {
        this.colores.forEach((color) {
          for (int i = 0; i < 5; i++) {
            stdout.write(color + "\t");
          }
          stdout.write("\n");
        });
      } else {
        for (int i = 0; i < 5; i++) {
          this.colores.forEach((color) {
            stdout.write(color + "\t");
          });
          stdout.write("\n");
        }
      }
    }
  }

  //Misma bandera
  bool mismaBandera(BanderaFranjas bandera2) {
    bool misma = true;

    if (this.isHorizontal != bandera2.isHorizontal) {
      misma = false;
    } else if (!listEquals(this.colores, bandera2.colores)) {
      misma = false;
    } else if (this.paisOrg != bandera2.paisOrg) {
      misma = false;
    }

    return misma;
  }

  //Mismos colores diferentes orientación
  bool mismoColorDiferenteOrientacion(BanderaFranjas bandera2) {
    bool misma = true;

    if (!listEquals(this.colores, bandera2.colores) || (this.isHorizontal == bandera2.isHorizontal)){
        misma = false;
    }

    return misma;
  }

  //Invertir colores de la bandera
  void invertirColores() => this.colores = this.colores.reversed.toList();

  //Invertir orientación de la bandera
  void invertirOrientacion() => this.isHorizontal = !this.isHorizontal;
}
