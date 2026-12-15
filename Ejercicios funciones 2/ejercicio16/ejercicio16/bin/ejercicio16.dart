/*
  16.- Explora la clase DateTime y las funciones disponibles para operar con fechas y horas.
*/

//'dart test' en el archivo de test para ejecutarlo. 
//'dart analyze' en analysis_options.yaml para ejecutar un analisis del codigo.

import 'package:intl/intl.dart';

void main(List<String> arguments) {
  //Fecha actual
  print("-- Clase DateTime --");
  DateTime now = DateTime.now();
  print("Fecha y hora actuales: $now");

  //Zona horaria(UTC)
  print("-- Fecha Actual en UTC --");
  DateTime nowUTC = DateTime.now().toUtc();
  print("Fecha y hora en UTC: $nowUTC");

  //Formateo de fechas (paquete INTL)
  print("-- Formateo de Fechas --");
  //HH para formato de 24 horas y hh para el de 12
  DateFormat customFormat = DateFormat("dd/MM/yyyy HH:mm:ss");
  String dateFormatted = customFormat.format(now);
  print("Fecha y hora formateada $dateFormatted");

  //Instanciación manual de fechas
  print("-- Comparación de Fechas --");
  bool isEqual = now == nowUTC;
  bool isNotEqual = now != nowUTC;
  print("date != date2: $isNotEqual");
  print("date == date2: $isEqual");

  bool isBefore = now.isBefore(nowUTC);
  bool isAfter = now.isAfter(nowUTC);
  print("date1 isBefore date2: $isBefore");
  print("date1 isAfter date2: $isAfter");

  //Lo ideal en difference es poner primero la fecha que sabemos que es anterior
  Duration difference = now.difference(nowUTC);
  print("difference between date1 and date2: $difference");

  //Aritmetica con fechas (DateTime)
  print("-- Aritmética con Fechas --");
  print("Añadimos 5 días a DateTime.now(): ${now.add(Duration(days: 5))}");
  //Se puede usar substract o add con números negativos para restar
  print("Restamos 2 días a DateTime.now(): ${now.add(Duration(days: -2))}");
  print("Restamos 7 días a DateTime.now(): ${now.subtract(Duration(days: 7))}");
}
