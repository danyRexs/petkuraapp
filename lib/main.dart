import 'package:flutter/material.dart'; // ELEMENTAL: Carga los componentes visuales básicos.
import 'package:petkuraapp/home/main_petkura.dart'; // ELEMENTAL: Conecta con tu pantalla principal.
import 'package:get/get.dart'; // ELEMENTAL: Librería para navegación y manejo de estados (como el cambio de temas).

// Función principal: Es el punto de entrada de TODO el programa.
void main() {
  // ELEMENTAL: Ordena al sistema encender la interfaz (inflar el widget raíz).
  runApp(const MyApp());
}

// Clase MyApp: El "contenedor padre" de toda tu aplicación.
class MyApp extends StatelessWidget {
  // ELEMENTAL: Constructor de la clase (usa una llave única para el sistema).
  const MyApp({super.key});

  @override // ELEMENTAL: Indica que vamos a definir nuestro propio diseño.
  Widget build(BuildContext context) {
    // ELEMENTAL: Define que la app usará el estilo de diseño de Google (Material) potenciado por GetX.
    return GetMaterialApp(
      // NO ELEMENTAL: Quita la banda roja de "Debug" de la esquina superior derecha.
      debugShowCheckedModeBanner: false,

      // NO ELEMENTAL: Nombre del proceso para el sistema operativo.
      title: 'PetKura App',

      // CONFIGURACIÓN TÉCNICA (MODO CLARO): Define colores cuando la app está en blanco.
      theme: ThemeData(
        brightness: Brightness.light, // ELEMENTAL: Avisa a Flutter que este es el tema claro.
        scaffoldBackgroundColor: Colors.white, // ELEMENTAL: Color de fondo blanco puro para las pantallas.
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF98E4D9)), // ELEMENTAL: Tu verde acua pastel elegante como semilla.
        useMaterial3: true, // ELEMENTAL: Activa la versión más moderna de Material Design.
      ),

      // CONFIGURACIÓN TÉCNICA (MODO OSCURO): Define colores cuando la app pasa a negro para ahorrar luz y batería.
      darkTheme: ThemeData(
        brightness: Brightness.dark, // ELEMENTAL: Avisa a Flutter que este es el tema oscuro.
        scaffoldBackgroundColor: const Color(0xFF121212), // ELEMENTAL: Negro mate elegante para no lastimar los ojos.
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF98E4D9), // ELEMENTAL: Mantenemos el verde acua de tu marca.
          brightness: Brightness.dark, // ELEMENTAL: Ajusta la paleta de colores para que combine con fondos oscuros.
        ),
        useMaterial3: true,
      ),

      // ELEMENTAL: Decide si arranca en Negro o Blanco siguiendo la configuración del teléfono del usuario por defecto.
      themeMode: ThemeMode.system,

      // ELEMENTAL: Define cuál es la primera pantalla que verá el usuario.
      home: const MainPetkura(),
    );
  }
}