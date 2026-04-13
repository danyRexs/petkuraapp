import 'dart:ui'; // Importamos la librería básica para manejar colores (Color)

// Definimos la clase AppColors para organizar nuestra paleta de colores institucional
class AppColors {

  // 'static' permite usar el color sin crear una copia de la clase (AppColors.mainColor)
  // 'final' asegura que el color no cambie durante la ejecución de la app

  // COLOR DE TEXTO SECUNDARIO: Un gris suave para textos que no son tan importantes
  static final Color textColor = const Color(0xFF545454);

  // COLOR PRINCIPAL (BRANDING): El color distintivo de PetKura (Verde Menta/Turquesa)
  static final Color mainColor = const Color(0xFF80DEEA);
  // Es el que usas en tu botón de búsqueda y títulos principales
  static final Color secondColor = const Color(0xFF19D2C1);
  // Tiffany color
  static final Color ThirdColor = const Color(0xFFB2EBF2);
  // COLORES PARA ICONOS: Tonos cálidos para diferenciar categorías de tareas
  static final Color iconColor1 = const Color(0xFFffd28d); // Naranja claro / Amarillo
  static final Color iconColor2 = const Color(0xFFfcab88); // Salmón / Naranja suave

  // COLOR DE PÁRRAFOS: Un tono café/grisáceo ideal para textos largos y legibles
  static final Color paraColor = const Color(0xFF8f837f);

  // COLOR DE FONDO DE BOTONES: Un tono casi blanco (Hueso) para fondos limpios
  static final Color buttonBackgroundColor = const Color(0xFFf7f6f4);

  // COLOR DE SEÑALIZACIÓN: Para textos de ayuda o pies de página (Grises)
  static final Color signColor = const Color(0xFFa9a29f);

  // COLOR DE TÍTULOS: Un café oscuro que da seriedad y contraste a los encabezados
  static final Color titleColor = const Color(0xFF5c524f);

  // COLOR NEGRO PRINCIPAL: Un tono muy oscuro (casi negro) para legibilidad máxima
  static final Color mainBlackColor = const Color(0xFF332d2b);

  // COLOR AMARILLO: Ideal para alertas, estrellas de calificación o avisos de vacunas
  static final Color yellowColor = const Color(0xFFffd379);

  // Rojo para el teléfono o alertas
  static final Color iconColorRed = const Color(0xFFFB3131);

  static final Color iconColorOrange = const Color(0xFFFF9800); // Un naranja cálido
}