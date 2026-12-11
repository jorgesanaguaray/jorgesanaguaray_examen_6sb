import 'package:flutter/material.dart'; // Importa widgets y claves del formulario.
import 'package:flutter_test/flutter_test.dart'; // Importa las herramientas de prueba.
import 'package:jorgesanaguaray_examen_6sb/main.dart'; // Importa la aplicación del examen.

Future<void> abrirRegistro(WidgetTester tester) async { // Reutiliza el acceso válido en las pruebas de registro.
  await tester.pumpWidget(const AgroInsumosApp()); // Construye la aplicación con su pantalla inicial.
  await tester.enterText(find.byKey(const Key('usuario')), 'JORGE SANAGUARAY'); // Introduce el usuario del estudiante.
  await tester.enterText(find.byKey(const Key('clave')), '1234'); // Introduce la contraseña requerida.
  await tester.tap(find.byKey(const Key('ingresar'))); // Presiona el botón de acceso.
  await tester.pumpAndSettle(); // Espera a que termine la navegación.
} // Termina la función compartida de acceso.

Future<void> completarCliente(WidgetTester tester) async { // Prepara un cliente ficticio para comprobar el resultado.
  await tester.enterText(find.byKey(const Key('nombre')), 'María Fernanda López'); // Escribe un nombre de ejemplo.
  await tester.enterText(find.byKey(const Key('cedula')), '0912345678'); // Escribe una cédula ficticia como texto.
  await tester.enterText(find.byKey(const Key('ciudad')), 'Guayaquil'); // Escribe la ciudad del ejemplo.
  await tester.ensureVisible(find.byKey(const Key('mostrar_datos'))); // Hace visible el botón en dispositivos pequeños.
  await tester.tap(find.byKey(const Key('mostrar_datos'))); // Solicita mostrar los datos capturados.
  await tester.pumpAndSettle(); // Reconstruye la pantalla después de setState.
} // Termina la función compartida del cliente.

void main() { // Agrupa las pruebas automáticas de los requisitos del examen.
  testWidgets('El acceso contiene los campos y oculta la contraseña', (tester) async { // Comprueba los controles iniciales.
    await tester.pumpWidget(const AgroInsumosApp()); // Abre el acceso antes de introducir datos.
    expect(find.text('Acceso · AgroInsumos'), findsOneWidget); // Comprueba el título solicitado.
    expect(find.byType(TextField), findsNWidgets(2)); // Exige dos campos de texto en el acceso.
    expect(tester.widget<TextField>(find.byKey(const Key('clave'))).obscureText, isTrue); // Verifica la contraseña oculta.
    final usuario = tester.widget<TextField>(find.byKey(const Key('usuario'))); // Obtiene el campo del usuario.
    final clave = tester.widget<TextField>(find.byKey(const Key('clave'))); // Obtiene el campo de la contraseña.
    expect(usuario.controller, isNotNull); // Comprueba el controlador del usuario.
    expect(clave.controller, isNotNull); // Comprueba el controlador de la contraseña.
    expect(identical(usuario.controller, clave.controller), isFalse); // Comprueba que los controladores son independientes.
    expect(find.byKey(const Key('ingresar')), findsOneWidget); // Comprueba el botón de acceso.
  }); // Termina la prueba de los controles iniciales.

  testWidgets('Un usuario distinto no puede ingresar con la clave correcta', (tester) async { // Comprueba el nombre autorizado.
    await tester.pumpWidget(const AgroInsumosApp()); // Abre una nueva instancia de la aplicación.
    await tester.enterText(find.byKey(const Key('usuario')), 'OTRO USUARIO'); // Usa un nombre no autorizado.
    await tester.enterText(find.byKey(const Key('clave')), '1234'); // Mantiene la contraseña correcta.
    await tester.tap(find.byKey(const Key('ingresar'))); // Intenta acceder con las credenciales indicadas.
    await tester.pumpAndSettle(); // Espera la animación del aviso.
    expect(find.text('Usuario o contraseña incorrectos'), findsOneWidget); // Exige el mensaje indicado en el PDF.
    expect(find.text('Registro de Cliente'), findsNothing); // Comprueba que no se abrió el registro.
  }); // Termina la prueba del usuario incorrecto.

  testWidgets('Una contraseña incorrecta impide el acceso', (tester) async { // Comprueba la validación de la contraseña.
    await tester.pumpWidget(const AgroInsumosApp()); // Abre una pantalla inicial independiente.
    await tester.enterText(find.byKey(const Key('usuario')), 'JORGE SANAGUARAY'); // Introduce el nombre autorizado.
    await tester.enterText(find.byKey(const Key('clave')), '9999'); // Introduce una contraseña incorrecta.
    await tester.tap(find.byKey(const Key('ingresar'))); // Intenta iniciar sesión.
    await tester.pumpAndSettle(); // Espera a que el aviso quede visible.
    expect(find.text('Usuario o contraseña incorrectos'), findsOneWidget); // Comprueba el SnackBar de error.
    expect(find.text('Registro de Cliente'), findsNothing); // Comprueba que el acceso sigue cerrado.
  }); // Termina la prueba de la contraseña incorrecta.

  testWidgets('El acceso correcto navega y pasa el usuario al registro', (tester) async { // Comprueba la navegación con datos.
    await abrirRegistro(tester); // Ejecuta el acceso con ambas credenciales correctas.
    expect(find.text('Registro de Cliente'), findsOneWidget); // Comprueba el segundo AppBar.
    expect(find.text('Bienvenido, JORGE SANAGUARAY'), findsOneWidget); // Comprueba el usuario recibido por el constructor.
    expect(find.byType(TextField), findsNWidgets(3)); // Comprueba los tres controles del cliente.
    expect(find.byKey(const Key('datos_cliente')), findsNothing); // Evita mostrar datos antes de pulsar el botón.
  }); // Termina la prueba de navegación y saludo.

  testWidgets('Mostrar datos presenta nombre cédula y ciudad', (tester) async { // Comprueba la lectura de los controladores.
    await abrirRegistro(tester); // Abre la pantalla de registro autorizada.
    await completarCliente(tester); // Completa y muestra el cliente de ejemplo.
    final resultado = tester.widget<Text>(find.byKey(const Key('datos_cliente'))); // Obtiene el texto generado.
    expect(resultado.data, 'Nombre: María Fernanda López\nCédula: 0912345678\nCiudad: Guayaquil'); // Comprueba los datos y el cero inicial.
    expect(tester.takeException(), isNull); // Descarta errores de construcción de la pantalla.
  }); // Termina la prueba del cliente mostrado.

  testWidgets('Una nueva pulsación actualiza los datos con setState', (tester) async { // Comprueba una segunda edición.
    await abrirRegistro(tester); // Accede al registro desde el Login.
    await completarCliente(tester); // Muestra por primera vez el cliente de ejemplo.
    await tester.enterText(find.byKey(const Key('ciudad')), 'Daule'); // Cambia solamente la ciudad.
    await tester.ensureVisible(find.byKey(const Key('mostrar_datos'))); // Mantiene accesible el botón.
    await tester.tap(find.byKey(const Key('mostrar_datos'))); // Actualiza el resultado con los nuevos valores.
    await tester.pumpAndSettle(); // Espera la reconstrucción iniciada por setState.
    final resultado = tester.widget<Text>(find.byKey(const Key('datos_cliente'))); // Consulta el resultado vigente.
    expect(resultado.data, contains('Ciudad: Daule')); // Comprueba que aparece la ciudad nueva.
    expect(resultado.data, isNot(contains('Ciudad: Guayaquil'))); // Descarta el valor anterior del resultado.
  }); // Termina la prueba de actualización reactiva.

  testWidgets('Los datos incompletos no se presentan como un cliente', (tester) async { // Comprueba los campos vacíos.
    await abrirRegistro(tester); // Abre el registro sin completar sus campos.
    await tester.ensureVisible(find.byKey(const Key('mostrar_datos'))); // Sitúa el botón dentro de la vista.
    await tester.tap(find.byKey(const Key('mostrar_datos'))); // Intenta mostrar un cliente vacío.
    await tester.pumpAndSettle(); // Espera a que se muestre el aviso.
    expect(find.text('Completa nombre, cédula y ciudad.'), findsOneWidget); // Comprueba la explicación del dato pendiente.
    expect(find.byKey(const Key('datos_cliente')), findsNothing); // Evita crear un resultado vacío.
  }); // Termina la prueba de los campos obligatorios.

  testWidgets('Volver regresa al Login sin errores de controladores', (tester) async { // Comprueba el cierre del registro.
    await abrirRegistro(tester); // Abre la ruta del registro de clientes.
    await tester.pageBack(); // Ejecuta la navegación de regreso del AppBar.
    await tester.pumpAndSettle(); // Espera a que termine la transición.
    expect(find.text('Acceso · AgroInsumos'), findsOneWidget); // Comprueba que vuelve al acceso.
    expect(find.text('Registro de Cliente'), findsNothing); // Comprueba que se cerró la ruta del registro.
    expect(tester.takeException(), isNull); // Comprueba que dispose no produjo una excepción.
  }); // Termina la prueba de regreso al acceso.
} // Termina el conjunto de pruebas widget.
