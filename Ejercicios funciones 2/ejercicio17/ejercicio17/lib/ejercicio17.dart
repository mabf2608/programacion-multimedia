//Función que valida si la cadena recibida como parámetro tiene formato de URL
bool validacionURL(String cadena) {
  RegExp url = RegExp(
    r"^https?:\/\/(?:www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b(?:[-a-zA-Z0-9()@:%_\+.~#?&\/=]*)$",
  );
  return url.hasMatch(cadena);
}

//Función que valida si la cadena recibida como parámetro tiene formato de Email
bool validacionEmail(String cadena) {
  RegExp email = RegExp(
    r"^[a-zA-Z0-9._+-]{1,256}@[a-zA-Z0-9-]{1,256}\.[a-zA-Z]{2,}$",
  );
  return email.hasMatch(cadena);
}

//Función que valida si la cadena recibida como parámetro tiene formato de DNI
bool validacionDNI(String cadena) {
  RegExp dni = RegExp(r"^[0-9]{8}[TRWAGMYFPDXBNJZSQVHLCKE]{1}$");
  return dni.hasMatch(cadena);
}