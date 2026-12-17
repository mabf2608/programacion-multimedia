bool validacionRGB(String cadena) {
  RegExp rgb = RegExp(r"^#(?:[a-fA-F0-9]{3}){1,2}$");
  return rgb.hasMatch(cadena);
}

bool validacionURL(String cadena) {
  RegExp url = RegExp(
    r"^https?:\/\/(?:www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b(?:[-a-zA-Z0-9()@:%_\+.~#?&\/=]*)$",
  );
  return url.hasMatch(cadena);
}

bool validacionEmail(String cadena) {
  RegExp email = RegExp(
    r"^[a-zA-Z0-9._+-]{1,256}@[a-zA-Z0-9-]{1,256}\.[a-zA-Z]{2,}$",
  );
  return email.hasMatch(cadena);
}

bool validacionDNI(String cadena) {
  RegExp dni = RegExp(r"^[0-9]{8}[TRWAGMYFPDXBNJZSQVHLCKE]{1}$");
  return dni.hasMatch(cadena);
} 