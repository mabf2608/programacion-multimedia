/*
  1.- Refactoriza el código para crear una clase Persona que contenga como atributos nombre, edad, altura. Declara el constructor para generar instancias, un método personaDescripcion() para que muestre una instancia justo como el print de ese código. Reescribe el método toString().
  
  - Una vez hecho esto, crea dos instancias de Persona y utilizalas para llamar al método personaDescripcion() y toString().
*/

class Persona {
  String? nombre;
  int? edad;
  double? altura;

  Persona(String nombre, int edad, double altura) {
    this.nombre = nombre;
    this.edad = edad;
    this.altura = altura;
  }

  void personaDescripcion() => print(
    "Me llamo ${this.nombre} tengo ${this.edad} años y mido ${this.altura} metros.",
  );

  @override
  String toString() =>
      "Nombre: ${this.nombre} | Edad: ${this.edad} años | Altura: ${this.altura} - metros ";
}

void main() {
  Persona persona1 = new Persona("Miguel", 24, 1.76);
  Persona persona2 = new Persona("Irene", 23, 1.65);

  persona1.personaDescripcion();
  persona2.personaDescripcion();

  print(persona1);
  print(persona2);
}
