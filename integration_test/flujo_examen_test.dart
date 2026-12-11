import 'package:flutter/material.dart'; // Importa widgets, claves y gestión del foco.
import 'package:flutter/services.dart'; // Permite ocultar el teclado real de Android.
import 'package:flutter_test/flutter_test.dart'; // Importa acciones y verificaciones de la interfaz.
import 'package:integration_test/integration_test.dart'; // Permite ejecutar el flujo en el emulador Android.
import 'package:jorgesanaguaray_examen_6sb/main.dart'; // Importa la aplicación del examen.

Future<void> ocultarTeclado(WidgetTester tester) async { // Prepara una captura sin teclado sobre los campos.
  FocusManager.instance.primaryFocus?.unfocus(); // Quita el foco del campo activo.
  await SystemChannels.textInput.invokeMethod<void>('TextInput.hide'); // Oculta el teclado real del emulador.
  await tester.pumpAndSettle(); // Espera la animación y el dibujo completo.
} // Termina la preparación visual de cada captura.

void main() { // Define la prueba con las tres evidencias solicitadas.
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized(); // Inicializa la conexión con Android.
  testWidgets('Flujo del examen con login error y cliente mostrado', (tester) async { // Ejecuta el recorrido de la entrega.
    await tester.pumpWidget(const AgroInsumosApp()); // Abre el acceso de AgroInsumos.
    await tester.pumpAndSettle(); // Espera el primer dibujo de la aplicación.
    binding.testTextInput.register(); // Controla la entrada de la prueba y evita que el teclado nativo reenvíe valores anteriores.
    addTearDown(binding.testTextInput.unregister); // Restablece el canal del teclado cuando termina la comprobación.
    await binding.convertFlutterSurfaceToImage(); // Habilita capturas de la superficie Flutter en Android.
    await tester.pumpAndSettle(); // Espera un fotograma después del cambio de superficie.
    await tester.enterText(find.byKey(const Key('usuario')), 'JORGE SANAGUARAY'); // Introduce el usuario requerido.
    await tester.enterText(find.byKey(const Key('clave')), '1234'); // Introduce la contraseña que permanece oculta.
    await ocultarTeclado(tester); // Deja visibles los campos y el botón Ingresar.
    expect(find.text('Acceso · AgroInsumos'), findsOneWidget); // Verifica el acceso antes de capturarlo.
    await binding.takeScreenshot('01_login'); // Guarda la evidencia del Login ejecutado en Android.
    await tester.enterText(find.byKey(const Key('clave')), '9999'); // Sustituye la clave por una incorrecta.
    await ocultarTeclado(tester); // Oculta el teclado para que el error sea legible.
    expect(tester.widget<TextField>(find.byKey(const Key('clave'))).controller!.text, '9999'); // Confirma el valor antes de validar.
    await tester.tap(find.byKey(const Key('ingresar'))); // Ejecuta la validación mediante el botón.
    await tester.pump(const Duration(milliseconds: 350)); // Completa la entrada del aviso sin esperar a que desaparezca.
    expect(find.text('Usuario o contraseña incorrectos'), findsOneWidget); // Exige el mensaje exacto de la consigna.
    expect(find.text('Registro de Cliente'), findsNothing); // Comprueba que el error impidió navegar.
    await binding.takeScreenshot('02_error'); // Guarda la evidencia del aviso en Android.
    await tester.enterText(find.byKey(const Key('clave')), '1234'); // Corrige la contraseña conservando el usuario.
    await ocultarTeclado(tester); // Cierra el teclado antes del acceso correcto.
    await tester.tap(find.byKey(const Key('ingresar'))); // Ejecuta Navigator.push desde el Login.
    await tester.pumpAndSettle(); // Espera la transición al registro.
    expect(find.text('Bienvenido, JORGE SANAGUARAY'), findsOneWidget); // Comprueba el usuario pasado por el constructor.
    await tester.enterText(find.byKey(const Key('nombre')), 'María Fernanda López'); // Introduce un cliente ficticio.
    await tester.enterText(find.byKey(const Key('cedula')), '0912345678'); // Conserva el cero inicial de la cédula ficticia.
    await tester.enterText(find.byKey(const Key('ciudad')), 'Guayaquil'); // Completa la ciudad del ejemplo.
    await ocultarTeclado(tester); // Deja espacio para el formulario y la tarjeta de resultado.
    await tester.ensureVisible(find.byKey(const Key('mostrar_datos'))); // Hace visible el botón del registro.
    await tester.tap(find.byKey(const Key('mostrar_datos'))); // Muestra los valores mediante setState.
    await tester.pumpAndSettle(); // Espera que el resultado quede dibujado.
    expect(find.byKey(const Key('datos_cliente')), findsOneWidget); // Comprueba la aparición del texto de datos.
    final resultado = tester.widget<Text>(find.byKey(const Key('datos_cliente'))); // Lee el texto presentado por Flutter.
    expect(resultado.data, 'Nombre: María Fernanda López\nCédula: 0912345678\nCiudad: Guayaquil'); // Verifica los tres datos.
    await binding.takeScreenshot('03_registro'); // Guarda la tercera evidencia con el resultado visible.
    expect(tester.takeException(), isNull); // Comprueba que no hubo errores de widgets.
  }); // Termina la prueba integrada del examen.
} // Termina el archivo de integración Android.
