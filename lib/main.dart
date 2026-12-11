import 'package:flutter/material.dart'; // Importa los widgets de Flutter.

const String usuarioValido = 'JORGE SANAGUARAY'; // Identifica al estudiante.
const String claveValida = '1234'; // Define la clave solicitada en el examen.

void main() { // Establece el punto de entrada de la aplicación.
  runApp(const AgroInsumosApp()); // Inicia el árbol de widgets de la app.
} // Termina la función principal.

class AgroInsumosApp extends StatelessWidget { // Configura la aplicación.
  const AgroInsumosApp({super.key}); // Permite identificar este widget.

  @override // Implementa el método de construcción del widget.
  Widget build(BuildContext context) { // Recibe el contexto de la interfaz.
    return MaterialApp( // Crea una aplicación con componentes Material.
      title: 'AgroInsumos El Campo', // Asigna el nombre de la aplicación.
      debugShowCheckedModeBanner: false, // Oculta la cinta de depuración.
      theme: ThemeData( // Unifica la presentación de las dos pantallas.
        useMaterial3: true, // Utiliza los componentes Material 3.
        colorScheme: ColorScheme.fromSeed( // Genera colores consistentes.
          seedColor: const Color(0xFF28623A), // Usa verde agrícola como base.
          brightness: Brightness.light, // Mantiene un fondo claro y legible.
        ), // Finaliza la configuración de colores.
        scaffoldBackgroundColor: const Color(0xFFF7F9F4), // Suaviza el fondo.
        appBarTheme: const AppBarTheme( // Define el aspecto del encabezado.
          backgroundColor: Color(0xFF28623A), // Colorea la barra de verde.
          foregroundColor: Colors.white, // Contrasta títulos e iconos.
          centerTitle: false, // Alinea el título con el contenido.
        ), // Finaliza el estilo de la barra superior.
        inputDecorationTheme: const InputDecorationThemeData( // Unifica campos.
          filled: true, // Distingue el área donde se escribe.
          fillColor: Colors.white, // Conserva el fondo de los campos blanco.
          border: OutlineInputBorder(), // Delimita cada entrada de texto.
        ), // Finaliza el estilo de los campos.
        elevatedButtonTheme: ElevatedButtonThemeData( // Unifica los botones.
          style: ElevatedButton.styleFrom( // Define su tamaño y contraste.
            minimumSize: const Size.fromHeight(52), // Facilita pulsarlos.
            backgroundColor: const Color(0xFF28623A), // Usa el verde principal.
            foregroundColor: Colors.white, // Permite leer el texto del botón.
          ), // Finaliza el estilo compartido del botón.
        ), // Finaliza la configuración de botones.
      ), // Finaliza el tema de la aplicación.
      home: const LoginScreen(), // Muestra primero la pantalla de acceso.
    ); // Devuelve la aplicación configurada.
  } // Termina la construcción de la aplicación.
} // Termina la clase raíz de la app.

class LoginScreen extends StatefulWidget { // Permite controlar el acceso.
  const LoginScreen({super.key}); // Define un constructor constante con key.

  @override // Implementa la creación del estado de esta pantalla.
  State<LoginScreen> createState() => _LoginScreenState(); // Crea su estado.
} // Termina la declaración del widget de acceso.

class _LoginScreenState extends State<LoginScreen> { // Conserva sus controles.
  final TextEditingController ctrlUsuario = TextEditingController(); // Usuario.
  final TextEditingController ctrlClave = TextEditingController(); // Contraseña.

  void _ingresar() { // Ejecuta la validación cuando se solicita ingresar.
    FocusScope.of(context).unfocus(); // Cierra el teclado antes de navegar.
    if (ctrlUsuario.text == usuarioValido && // Comprueba el nombre y apellido.
        ctrlClave.text == claveValida) { // Comprueba también la clave 1234.
      ScaffoldMessenger.of(context).hideCurrentSnackBar(); // Retira avisos.
      Navigator.push<void>( // Abre la segunda pantalla sin borrar el Login.
        context, // Indica desde qué pantalla se realiza la navegación.
        MaterialPageRoute<void>( // Construye la ruta hacia el registro.
          builder: (context) => RegistroScreen( // Crea el formulario de cliente.
            usuario: ctrlUsuario.text, // Envía el usuario que inició sesión.
          ), // Finaliza el constructor de la pantalla de registro.
        ), // Finaliza la ruta de navegación.
      ); // Ejecuta el cambio de pantalla con Navigator.push.
    } else { // Atiende el caso de credenciales incorrectas.
      ScaffoldMessenger.of(context).hideCurrentSnackBar(); // Evita acumularlos.
      ScaffoldMessenger.of(context).showSnackBar( // Presenta el aviso de error.
        const SnackBar( // Crea un mensaje breve en la pantalla actual.
          content: Text('Usuario o contraseña incorrectos'), // Informa el error.
        ), // Finaliza el mensaje de credenciales incorrectas.
      ); // Muestra el SnackBar sin permitir el acceso.
    } // Termina la validación condicional de credenciales.
  } // Termina el procedimiento de ingreso.

  @override // Libera los recursos cuando esta pantalla se destruye.
  void dispose() { // Evita mantener controladores innecesarios en memoria.
    ctrlUsuario.dispose(); // Libera el controlador del nombre de usuario.
    ctrlClave.dispose(); // Libera el controlador de la contraseña.
    super.dispose(); // Completa la liberación del estado de Flutter.
  } // Termina la limpieza de recursos del acceso.

  @override // Construye la pantalla utilizando su estado actual.
  Widget build(BuildContext context) { // Recibe el contexto del acceso.
    return Scaffold( // Proporciona la estructura de la primera pantalla.
      appBar: AppBar( // Presenta el encabezado solicitado en la consigna.
        title: const Text('Acceso · AgroInsumos'), // Identifica el acceso.
      ), // Finaliza la barra superior del Login.
      body: SafeArea( // Respeta las zonas reservadas del dispositivo.
        child: SingleChildScrollView( // Permite desplazarse al abrir el teclado.
          padding: const EdgeInsets.all(24), // Separa contenido de los bordes.
          child: Center( // Centra el formulario en pantallas más anchas.
            child: ConstrainedBox( // Evita un formulario excesivamente ancho.
              constraints: const BoxConstraints(maxWidth: 480), // Limita ancho.
              child: Column( // Organiza los elementos de arriba hacia abajo.
                crossAxisAlignment: CrossAxisAlignment.stretch, // Alinea campos.
                children: [ // Agrupa la identidad y los controles del acceso.
                  const SizedBox(height: 28), // Separa el encabezado del cuerpo.
                  const Icon( // Identifica visualmente el contexto agrícola.
                    Icons.agriculture, // Representa una actividad del campo.
                    size: 68, // Mantiene el icono visible sin dominar el diseño.
                    color: Color(0xFF28623A), // Repite el color de la marca.
                  ), // Finaliza el icono de la aplicación.
                  const SizedBox(height: 16), // Separa el icono del nombre.
                  const Text( // Presenta el nombre de la empresa del ejercicio.
                    'AgroInsumos El Campo', // Identifica el almacén agrícola.
                    textAlign: TextAlign.center, // Centra el nombre comercial.
                    style: TextStyle( // Destaca el nombre de la organización.
                      fontSize: 25, // Define un título legible.
                      fontWeight: FontWeight.bold, // Refuerza su jerarquía.
                    ), // Finaliza el estilo del nombre comercial.
                  ), // Finaliza el título de la empresa.
                  const SizedBox(height: 8), // Separa título y explicación.
                  const Text( // Explica para qué sirve esta pantalla.
                    'Ingresa para registrar los datos de tus clientes.', // Guía.
                    textAlign: TextAlign.center, // Centra la frase de ayuda.
                  ), // Finaliza la explicación del acceso.
                  const SizedBox(height: 32), // Separa la identidad del formulario.
                  TextField( // Permite escribir el nombre de usuario.
                    key: const Key('usuario'), // Facilita las pruebas.
                    controller: ctrlUsuario, // Conserva y permite leer su texto.
                    textCapitalization: TextCapitalization.characters, // Sugiere mayúsculas.
                    textInputAction: TextInputAction.next, // Avanza al siguiente campo.
                    decoration: const InputDecoration( // Identifica la entrada.
                      labelText: 'Usuario', // Muestra la etiqueta requerida.
                      prefixIcon: Icon(Icons.person_outline), // Ilustra el campo.
                    ), // Finaliza la decoración del usuario.
                  ), // Finaliza el campo de usuario.
                  const SizedBox(height: 20), // Separa ambos campos de acceso.
                  TextField( // Permite escribir la contraseña autorizada.
                    key: const Key('clave'), // Identifica el campo en pruebas.
                    controller: ctrlClave, // Lee la clave con su propio controlador.
                    obscureText: true, // Oculta los caracteres de la contraseña.
                    enableSuggestions: false, // Evita sugerencias para la clave.
                    autocorrect: false, // Evita modificar la contraseña escrita.
                    textInputAction: TextInputAction.done, // Ofrece terminar entrada.
                    onSubmitted: (_) => _ingresar(), // También valida con el teclado.
                    decoration: const InputDecoration( // Identifica la contraseña.
                      labelText: 'Contraseña', // Muestra la etiqueta requerida.
                      prefixIcon: Icon(Icons.lock_outline), // Ilustra el campo.
                    ), // Finaliza la decoración de la contraseña.
                  ), // Finaliza el campo de contraseña.
                  const SizedBox(height: 28), // Separa campos y acción principal.
                  ElevatedButton( // Crea el botón solicitado para entrar.
                    key: const Key('ingresar'), // Identifica la acción de acceso.
                    onPressed: _ingresar, // Ejecuta la validación con if.
                    child: const Text('Ingresar'), // Presenta el nombre requerido.
                  ), // Finaliza el botón de ingreso.
                ], // Finaliza la lista de elementos del acceso.
              ), // Finaliza la columna del formulario.
            ), // Finaliza el límite de ancho del formulario.
          ), // Finaliza el centrado del contenido.
        ), // Finaliza el contenedor desplazable.
      ), // Finaliza el área segura de la pantalla.
    ); // Devuelve la primera pantalla completa.
  } // Termina la construcción del Login.
} // Termina el estado de la pantalla de acceso.

class RegistroScreen extends StatefulWidget { // Declara la segunda pantalla.
  const RegistroScreen({super.key, required this.usuario}); // Exige el usuario.
  final String usuario; // Guarda el nombre recibido desde la pantalla de acceso.

  @override // Crea el estado que manejará los datos del cliente.
  State<RegistroScreen> createState() => _RegistroScreenState(); // Inicia estado.
} // Termina el widget de registro de cliente.

class _RegistroScreenState extends State<RegistroScreen> { // Maneja el registro.
  final TextEditingController ctrlNombre = TextEditingController(); // Nombre.
  final TextEditingController ctrlCedula = TextEditingController(); // Cédula.
  final TextEditingController ctrlCiudad = TextEditingController(); // Ciudad.
  String? datos; // Mantiene el resultado hasta que se presione Mostrar datos.

  void _mostrarDatos() { // Lee los campos y actualiza el contenido mostrado.
    final String nombre = ctrlNombre.text.trim(); // Lee el nombre sin extremos vacíos.
    final String cedula = ctrlCedula.text.trim(); // Lee la cédula como texto.
    final String ciudad = ctrlCiudad.text.trim(); // Lee la ciudad del cliente.
    if (nombre.isEmpty || cedula.isEmpty || ciudad.isEmpty) { // Revisa requeridos.
      ScaffoldMessenger.of(context).hideCurrentSnackBar(); // Sustituye otro aviso.
      ScaffoldMessenger.of(context).showSnackBar( // Informa los datos faltantes.
        const SnackBar( // Presenta una validación comprensible.
          content: Text('Completa nombre, cédula y ciudad.'), // Solicita completar.
        ), // Finaliza el aviso de campos obligatorios.
      ); // Muestra el aviso sin crear un resultado incompleto.
      return; // Espera a que los tres campos tengan contenido.
    } // Termina la comprobación de campos vacíos.
    FocusScope.of(context).unfocus(); // Cierra el teclado para ver el resultado.
    ScaffoldMessenger.of(context).hideCurrentSnackBar(); // Retira avisos previos.
    setState(() { // Reconstruye la pantalla con los datos leídos.
      datos = 'Nombre: $nombre\n' // Agrega el nombre a la primera línea.
          'Cédula: $cedula\n' // Agrega la cédula a la segunda línea.
          'Ciudad: $ciudad'; // Agrega la ciudad a la tercera línea.
    }); // Finaliza la actualización reactiva del estado.
  } // Termina la acción de mostrar los datos del cliente.

  @override // Libera los controladores de la pantalla de registro.
  void dispose() { // Limpia recursos cuando se vuelve a la pantalla de acceso.
    ctrlNombre.dispose(); // Libera el controlador del nombre completo.
    ctrlCedula.dispose(); // Libera el controlador de la cédula.
    ctrlCiudad.dispose(); // Libera el controlador de la ciudad.
    super.dispose(); // Completa la liberación del estado.
  } // Termina la limpieza de recursos del registro.

  @override // Describe la interfaz que depende del estado del registro.
  Widget build(BuildContext context) { // Recibe el contexto de la pantalla.
    return Scaffold( // Define una estructura propia para la segunda pantalla.
      appBar: AppBar( // Permite reconocer el registro y volver al Login.
        title: const Text('Registro de Cliente'), // Usa el título requerido.
      ), // Finaliza la barra de la pantalla de registro.
      body: SafeArea( // Evita solaparse con las zonas del sistema Android.
        child: SingleChildScrollView( // Conserva acceso a campos y resultado.
          padding: const EdgeInsets.all(24), // Agrega margen interior uniforme.
          child: Center( // Mantiene el formulario centrado en pantallas amplias.
            child: ConstrainedBox( // Limita el ancho del contenido.
              constraints: const BoxConstraints(maxWidth: 480), // Fija su máximo.
              child: Column( // Ordena saludo, formulario y resultado.
                crossAxisAlignment: CrossAxisAlignment.stretch, // Alinea bordes.
                children: [ // Define los elementos de la segunda pantalla.
                  Text( // Presenta el dato recibido por el constructor.
                    'Bienvenido, ${widget.usuario}', // Saluda al usuario autenticado.
                    style: const TextStyle( // Destaca la sesión activa.
                      fontSize: 19, // Permite leer un nombre de usuario largo.
                      fontWeight: FontWeight.bold, // Resalta el saludo.
                      color: Color(0xFF28623A), // Aplica el color principal.
                    ), // Finaliza el estilo del saludo.
                  ), // Finaliza el saludo con el usuario recibido.
                  const SizedBox(height: 8), // Separa el saludo de la ayuda.
                  const Text( // Explica la acción disponible al empleado.
                    'Completa la información del cliente que llega al almacén.', // Guía.
                  ), // Finaliza el texto de orientación.
                  const SizedBox(height: 24), // Separa la ayuda de los campos.
                  TextField( // Recoge el nombre completo del cliente.
                    key: const Key('nombre'), // Identifica el campo en pruebas.
                    controller: ctrlNombre, // Usa un controlador propio para el nombre.
                    textCapitalization: TextCapitalization.words, // Sugiere iniciales.
                    textInputAction: TextInputAction.next, // Avanza al siguiente campo.
                    decoration: const InputDecoration( // Identifica el nombre.
                      labelText: 'Nombre completo', // Muestra la etiqueta requerida.
                      prefixIcon: Icon(Icons.badge_outlined), // Ilustra identidad.
                    ), // Finaliza la decoración del nombre.
                  ), // Finaliza el primer campo del registro.
                  const SizedBox(height: 18), // Separa nombre y cédula.
                  TextField( // Recoge la cédula sin convertirla a número.
                    key: const Key('cedula'), // Facilita localizar el campo.
                    controller: ctrlCedula, // Mantiene el texto de la cédula.
                    keyboardType: TextInputType.number, // Sugiere teclado numérico.
                    textInputAction: TextInputAction.next, // Avanza al campo ciudad.
                    decoration: const InputDecoration( // Identifica la cédula.
                      labelText: 'Cédula', // Conserva la etiqueta de la consigna.
                      prefixIcon: Icon(Icons.credit_card_outlined), // Ilustra el dato.
                    ), // Finaliza la decoración de la cédula.
                  ), // Finaliza el segundo campo del registro.
                  const SizedBox(height: 18), // Separa cédula y ciudad.
                  TextField( // Recoge la ciudad del cliente.
                    key: const Key('ciudad'), // Identifica el último campo.
                    controller: ctrlCiudad, // Mantiene el texto de la ciudad.
                    textCapitalization: TextCapitalization.words, // Sugiere iniciales.
                    textInputAction: TextInputAction.done, // Permite terminar entrada.
                    onSubmitted: (_) => _mostrarDatos(), // Ofrece la misma acción.
                    decoration: const InputDecoration( // Identifica el domicilio.
                      labelText: 'Ciudad', // Presenta la etiqueta requerida.
                      prefixIcon: Icon(Icons.location_city_outlined), // Ilustra ciudad.
                    ), // Finaliza la decoración de la ciudad.
                  ), // Finaliza el tercer campo del registro.
                  const SizedBox(height: 24), // Separa campos y botón principal.
                  ElevatedButton( // Permite mostrar la información capturada.
                    key: const Key('mostrar_datos'), // Identifica la acción de mostrar.
                    onPressed: _mostrarDatos, // Lee controladores y llama setState.
                    child: const Text('Mostrar datos'), // Usa el nombre solicitado.
                  ), // Finaliza el botón que actualiza el resultado.
                  if (datos != null) ...[ // Muestra el resultado después de guardarlo.
                    const SizedBox(height: 24), // Separa formulario y datos.
                    Semantics( // Hace accesible la actualización del resultado.
                      liveRegion: true, // Anuncia el cambio a lectores de pantalla.
                      child: Container( // Agrupa visualmente los datos capturados.
                        padding: const EdgeInsets.all(18), // Da espacio al texto.
                        decoration: BoxDecoration( // Distingue el resultado.
                          color: const Color(0xFFE8F1E5), // Emplea un fondo suave.
                          borderRadius: BorderRadius.circular(12), // Suaviza bordes.
                          border: Border.all( // Delimita el resumen del cliente.
                            color: const Color(0xFFB5CBAE), // Contrasta suavemente.
                          ), // Finaliza el borde del resultado.
                        ), // Finaliza el diseño del contenedor.
                        child: Column( // Ordena el título y los datos del cliente.
                          crossAxisAlignment: CrossAxisAlignment.start, // Alinea texto.
                          children: [ // Define el contenido del resultado.
                            const Text( // Identifica la información mostrada.
                              'Datos del cliente', // Presenta un título descriptivo.
                              style: TextStyle( // Destaca el encabezado del resumen.
                                fontSize: 17, // Da jerarquía al título.
                                fontWeight: FontWeight.bold, // Resalta el encabezado.
                              ), // Finaliza el estilo del encabezado.
                            ), // Finaliza el título del resultado.
                            const SizedBox(height: 10), // Separa título y detalle.
                            Text( // Muestra las tres líneas armadas con setState.
                              datos!, // Usa el resultado que ya existe en el estado.
                              key: const Key('datos_cliente'), // Facilita verificarlo.
                              style: const TextStyle( // Mantiene el detalle legible.
                                fontSize: 16, // Define el tamaño de los datos.
                                height: 1.6, // Separa las líneas del resumen.
                              ), // Finaliza el estilo del detalle.
                            ), // Finaliza el texto de los datos capturados.
                          ], // Finaliza el contenido del resultado.
                        ), // Finaliza la columna del resumen.
                      ), // Finaliza el contenedor del cliente.
                    ), // Finaliza la semántica del resultado reactivo.
                  ], // Finaliza los elementos condicionales del resumen.
                ], // Finaliza los controles de la pantalla de registro.
              ), // Finaliza la columna del formulario de cliente.
            ), // Finaliza el límite de ancho.
          ), // Finaliza el centrado del contenido.
        ), // Finaliza el contenedor desplazable del registro.
      ), // Finaliza el área segura de la segunda pantalla.
    ); // Devuelve la pantalla completa de Registro de Cliente.
  } // Termina la construcción del registro.
} // Termina el estado de la segunda pantalla.
