# Examen práctico de Lenguaje de Programación 5

Aplicación Flutter **AgroInsumos El Campo** de Jorge Sanaguaray Gusqui, sexto semestre, paralelo 6SB. Proyecto: `jorgesanaguaray_examen_6sb`.

## Capturas de la aplicación

Ejecución real en el emulador Android Pixel 5. Haz clic en una captura para verla en tamaño completo.

| Acceso | Error de credenciales | Registro con datos |
| :---: | :---: | :---: |
| <a href="evidencias/01_login.png"><img src="evidencias/01_login.png" alt="Login de AgroInsumos con el usuario y la contraseña oculta" width="240"></a> | <a href="evidencias/02_error.png"><img src="evidencias/02_error.png" alt="Aviso Usuario o contraseña incorrectos en la pantalla de acceso" width="240"></a> | <a href="evidencias/03_registro.png"><img src="evidencias/03_registro.png" alt="Registro de Cliente con saludo y datos de nombre cédula y ciudad" width="240"></a> |

## Evidencias de la entrega

- [Word con las capturas de ejecución y las comprobaciones](docs/Evidencias_Examen_LP5_Jorge_Sanaguaray.docx).
- [Capturas originales del emulador](evidencias/).
- [Registro de verificación](VERIFICACION.md).
- [Código Dart comentado línea por línea](lib/main.dart).

## Acceso de demostración

- Usuario: `JORGE SANAGUARAY`
- Contraseña: `1234`

La comparación de credenciales distingue mayúsculas, espacios y caracteres. El teclado sugiere mayúsculas para el usuario, pero el programa no modifica silenciosamente lo escrito.

## Funcionamiento

1. Abrir la aplicación en un emulador Android.
2. Escribir una credencial incorrecta y pulsar **Ingresar**: aparece **Usuario o contraseña incorrectos** y se mantiene la pantalla de acceso.
3. Escribir las credenciales indicadas y pulsar **Ingresar**: `Navigator.push` abre **Registro de Cliente** y pasa el usuario al constructor.
4. Completar **Nombre completo**, **Cédula** y **Ciudad**.
5. Pulsar **Mostrar datos**: los controladores proporcionan sus textos y `setState` actualiza el resumen en la misma pantalla.
6. Editar cualquier dato y volver a pulsar **Mostrar datos** para actualizar el resultado. La flecha superior permite volver al acceso.

Los tres campos del cliente son obligatorios. La cédula se conserva como texto para no perder ceros iniciales; no se aplica una validación de dígito verificador que la consigna no solicita.

## Abrir y ejecutar

Se requiere Flutter instalado con soporte de Android y un emulador creado en Android Studio. Desde la carpeta del proyecto:

```powershell
flutter pub get
flutter devices
flutter run -d ID_DEL_EMULADOR
```

Sustituir `ID_DEL_EMULADOR` por el identificador mostrado por `flutter devices`.

También puedes abrir esta carpeta en Android Studio, seleccionar el SDK de Flutter, iniciar un dispositivo desde Device Manager y ejecutar `lib/main.dart` con Run. La entrega se verificó con Flutter 3.47.7 y Dart 3.13.5.

## Comprobaciones

```powershell
flutter analyze
flutter test
flutter build apk --debug
```

Los resultados de ejecución y las capturas del emulador se incluyen en el documento Word de evidencias de la entrega. El código de la aplicación está en `lib/main.dart` y contiene comentarios explicativos en cada línea de código.

El 10 de diciembre de 2026 se aprobaron ocho pruebas de widgets y una prueba de integración en el emulador Pixel 5. `flutter analyze` terminó con `No issues found!` y la compilación Android terminó correctamente.

Para regenerar las tres capturas originales con el emulador iniciado:

```powershell
flutter drive --driver=test_driver/integration_test.dart --target=integration_test/flujo_examen_test.dart -d emulator-5554
```

Si el emulador tiene otro identificador, sustituye `emulator-5554`. La prueba guarda `01_login.png`, `02_error.png` y `03_registro.png` en `evidencias/`. La entrada de texto se controla desde el marco de pruebas; las pantallas se ejecutan y renderizan realmente en Android.

El ZIP conserva el código, las pruebas, la configuración Android y las evidencias. Omite archivos generados, cachés y rutas locales de la computadora: `flutter pub get` y la primera compilación los regeneran.

## Alcance

Esta aplicación reproduce el ejercicio solicitado: dos pantallas, validación local de acceso, navegación con paso de datos y presentación reactiva de un cliente. Los datos del formulario permanecen en memoria mientras esa pantalla está abierta; no se utiliza una base de datos, un servidor ni correo electrónico. La contraseña fija corresponde exclusivamente a esta demostración académica.
