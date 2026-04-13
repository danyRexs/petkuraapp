import 'package:flutter/material.dart'; // ELEMENTAL: Carga los componentes visuales básicos de diseño de Google.
import 'package:petkuraapp/home/pet_vet_body.dart'; // ELEMENTAL: Conecta con el cuerpo deslizable de las veterinarias.
import '../components/dimensions.dart';
import 'colors.dart'; // ELEMENTAL: Importa tu paleta de colores personalizada de Petkura.
import '../widgets/big_text.dart'; // ELEMENTAL: Importa tu widget de títulos grandes.
import '../widgets/small_text.dart'; // ELEMENTAL: Importa tu widget de textos pequeños.
import 'package:get/get.dart'; // ELEMENTAL: Librería para cambiar entre temas claro/oscuro al instante.

// Clase MainPetkura: El cascarón de la pantalla principal (Stateful porque cambia de aspecto).
class MainPetkura extends StatefulWidget {
  const MainPetkura({super.key});

  @override
  State<MainPetkura> createState() => _MainPetkuraState();
}

class _MainPetkuraState extends State<MainPetkura> {
  @override
  Widget build(BuildContext context) {
    // LÓGICA: Pregunta a GetX si el sistema está actualmente en Modo Oscuro.
    bool isDarkMode = Get.isDarkMode;

    return Scaffold(
      // LÓGICA: Pinta el fondo blanco o negro dependiendo del tema del celular.
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: Column(
        children: [
          // 1. ENCABEZADO (Header)
          Container(
            margin:  EdgeInsets.only(top: Dimensions.height30, bottom:Dimensions.height30,), // LÓGICA: Baja el diseño para que no choque con la cámara del celular.
            padding: EdgeInsets.only(left: Dimensions.width20, right: Dimensions.width20), // LÓGICA: Deja un margen elegante a los lados.
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween, // LÓGICA: Empuja los textos a la izquierda y los botones a la derecha.
              children: [

                // --- SECCIÓN IZQUIERDA: Nombre de la App y Ciudad ---
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start, // LÓGICA: Alinea los textos en línea recta hacia la izquierda.
                  children: [
                    BigText(text: "Petkura", color: AppColors.mainColor), // LÓGICA: Título de tu marca en verde aqua.
                    Row(
                      children: [
                        SmallText(
                            text: "Celaya",
                            size: Dimensions.font15,
                            color: isDarkMode ? Colors.white70 : AppColors.textColor // LÓGICA: Si está en negro, aclara el texto para leerlo.
                        ),
                        Icon(
                          Icons.arrow_drop_down_rounded,
                          color: isDarkMode ? Colors.white70 : Colors.black54, // LÓGICA: Si está en negro, pinta la flecha blanca.
                        )
                      ],
                    )
                  ],
                ),

                // --- SECCIÓN DERECHA: Botón de Sol/Luna y Lupa ---
                Row(
                  children: [

                    // 🌙☀️ SUB-BOTÓN 1: Interruptor de Modo Oscuro/Claro
                    GestureDetector(
                      onTap: () {
                        // LÓGICA: Si es oscuro pásalo a claro, si es claro pásalo a oscuro.
                        Get.changeThemeMode(
                          isDarkMode ? ThemeMode.light : ThemeMode.dark,
                        );
                        // ELEMENTAL: Ordena a Flutter redibujar la pantalla para que cambie el icono inmediatamente.
                        setState(() {});
                      },
                      child: Container(
                        width: Dimensions.height45,
                        height: Dimensions.height45,
                        margin:  EdgeInsets.only(right: Dimensions.width10), // LÓGICA: Separa este botón del de la lupa.
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(Dimensions.radios15), // LÓGICA: Bordes curvos elegantes.
                          color: isDarkMode ? Colors.grey[800] : Colors.grey[200], // LÓGICA: Color de botón que combine con el fondo.
                        ),
                        child: Icon(
                          isDarkMode ? Icons.wb_sunny : Icons.nights_stay, // LÓGICA: Muestra un sol si es noche y una luna si es día.
                          color: isDarkMode ? Colors.yellow[600] : Colors.indigo[700], // LÓGICA: Color amarillo si es sol, azul si es luna.
                        ),
                      ),
                    ),

                    // 🔍 SUB-BOTÓN 2: Botón de Búsqueda
                    GestureDetector(
                      onTap: () {
                        print("¡Pulsaste buscar!"); // LÓGICA: Mensaje de prueba en consola cuando tocas la lupa.
                      },
                      child: Container(
                        width: Dimensions.height45,
                        height: Dimensions.height45,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(Dimensions.radios15),
                          color: AppColors.mainColor, // LÓGICA: Tu verde aqua de marca.
                        ),
                        child: const Icon(Icons.search, color: Colors.white), // LÓGICA: Lupa blanca clásica.
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // 2. 🔵 CUERPO DESLIZANTE (Las tarjetas de veterinarias)
          Expanded(
            child: SingleChildScrollView(
              child: VetPageBody(), // LÓGICA: Llama al diseño de las veterinarias que hicimos antes.
            ),
          ),
        ],
      ),
    );
  }
}