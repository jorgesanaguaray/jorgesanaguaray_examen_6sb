import 'dart:io'; // Permite guardar en el equipo las capturas del emulador.
import 'package:integration_test/integration_test_driver_extended.dart'; // Conecta Flutter Drive con Android.

Future<void> main() async { // Inicia el conductor de la prueba desde el equipo.
  await integrationDriver( // Ejecuta la prueba y recibe sus evidencias sin modificarlas.
    onScreenshot: (String nombre, List<int> bytes, [Map<String, Object?>? argumentos]) async { // Recibe cada imagen del emulador.
      final carpeta = Directory('evidencias'); // Establece la carpeta relativa de las tres capturas.
      await carpeta.create(recursive: true); // Crea la carpeta cuando no existe.
      final archivo = File('${carpeta.path}/$nombre.png'); // Construye el nombre de la captura recibida.
      await archivo.writeAsBytes(bytes, flush: true); // Guarda los bytes originales de la evidencia.
      return archivo.lengthSync() > 0; // Comprueba que el archivo no está vacío.
    }, // Termina la recepción de la imagen.
  ); // Termina la ejecución del conductor.
} // Termina el punto de entrada del conductor.
