# Verificación del examen LP5

Fecha: 10 de diciembre de 2026, America/Guayaquil.

- Proyecto: `jorgesanaguaray_examen_6sb`.
- Flutter: 3.47.7; Dart: 3.13.5.
- Ejecución: Android Emulator Pixel 5, dispositivo `emulator-5554`.
- `flutter analyze`: `No issues found!`.
- `flutter test`: ocho pruebas aprobadas.
- `flutter drive`: una prueba integrada del recorrido completo aprobada.
- `flutter build apk --debug --target lib/main.dart`: compilación correcta de la aplicación normal.

Las pruebas de widgets cubren campos y contraseña oculta, usuario incorrecto, clave incorrecta, navegación con paso del usuario, presentación de datos, actualización reactiva, rechazo de campos vacíos y regreso al Login. Se verifica que la cédula conserve el cero inicial.

La prueba integrada introduce las credenciales de demostración, captura el acceso, provoca el aviso de error y abre Registro de Cliente con el usuario correcto. Completa un cliente ficticio y verifica el texto final antes de capturarlo. Las imágenes PNG de `evidencias/` conservan los bytes devueltos por el emulador, sin recrear las pantallas como ilustraciones.

El documento Word contiene esas tres capturas y las instrucciones para abrir y ejecutar el proyecto. El código de la aplicación y de las pruebas tiene comentarios explicativos en cada línea de código. Los controladores se liberan mediante `dispose`.

Esta comprobación no asigna una calificación. La aplicación sigue el alcance del ejercicio: validación local con `JORGE SANAGUARAY` / `1234` y datos del cliente mostrados en memoria.
