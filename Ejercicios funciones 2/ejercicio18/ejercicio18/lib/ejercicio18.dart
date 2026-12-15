bool validacionRGB(String cadena) {
  RegExp rgb = RegExp(r"^#(?:[a-fA-F0-9]{3}){1,2}$");
  return rgb.hasMatch(cadena);
}