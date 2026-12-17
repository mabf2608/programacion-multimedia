/* 
  15.- La clase URI provee funciones para codificar, decodificar, manipular e interpretar URIs. Después de consultar la documentación oficial, y también este artículo explicativo, haz un programa que declare un string que contenga una URI, haga la decodificación, lo parsee y extraiga sus diferentes partes: scheme, host, path, fragment, origin, queryParameters y las muestre por pantalla.
  
  Construye también un objeto de la clase URI definiendo cada una de sus partes. 

  Prueba diferentes tipos de URIs como se indica en el artículo indicado.
*/

void main() {
  String direccion = "https://github.com/search?q=Flutter%20Dart&type=repositories";

  String decodificada = Uri.decodeFull(direccion);

  print("URI original: $direccion");
  print("URI decodificada: $decodificada");

  Uri uri = Uri.parse(direccion);

  print("----------------------------------------------");
  print("Scheme: ${uri.scheme}");
  print("Host: ${uri.host}");
  print("Path: ${uri.path}");
  print("Fragment: ${uri.fragment}");
  print("Origin: ${uri.origin}");
  print("Query Parameters: ${uri.queryParameters}");

  Uri nuevaUri = Uri(
    scheme: "https",
    host: "github.com",
    path: "/mabf2608/programacion-multimedia",
    fragment: "readme",
  );

  print("----------------------------------------------");
  print("URI construida: $nuevaUri");
  
  Uri web = Uri.parse("https://www.google.es");
  Uri ftp = Uri.parse("ftp://ftp.gnu.org/gnu/");
  Uri correo = Uri.parse("mailto:usuario@example.com");
  Uri archivo = Uri.parse("file:///C:/Windows/System32");

  print("----------------------------------------------");
  print("HTTPS: $web");
  print("FTP: $ftp");
  print("MAILTO: $correo");
  print("FILE: $archivo");
}
