/*
  2.- Añade nuevas funcionalidades para que se pueda:
        ● obtener el número de ratings
        ● añadir otro rating
        ● añadir otros ratings (más de uno)
        ● calcular el rating medio
*/

class Restaurant {
  const Restaurant({
    required this.name,
    required this.cuisine,
    required this.ratings,
  });

  final String name;
  final String cuisine;
  final List<double> ratings;

  // Obtener el numero total de ratings
  int getNumRatings() => this.ratings.length;

  // Añadir un nuevo rating
  void addRating(double rating) => this.ratings.add(rating);

  // Añadir varios ratings
  void addRatings(List<double> ratings) => this.ratings.addAll(ratings);

  // Calcular rating medio
  double getAverageRating() {
    double suma = 0;

    if (this.ratings.isEmpty) {
      return 0.0;
    }

    this.ratings.forEach((rating) {
      suma += rating;
    });

    return suma / this.getNumRatings();
  }
}
