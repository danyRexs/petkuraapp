
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:petkuraapp/components/dimensions.dart'; // Importante: Da acceso a colores y estilos de texto

// Definimos una clase personalizada que HEREDA de StatelessWidget (un widget que no cambia de estado)
class BigText extends StatelessWidget {

  // VARIABLES DE CONFIGURACIÓN (Propiedades del Widget)
  // tipo de variable , tipo de dato, nombre de variable.
  final  Color? color;         // Color opcional (si no se envía, usará uno por defecto)
  final String text;          // El texto que se va a mostrar (obligatorio)
  final double size;          // Tamaño de la fuente (con valor inicial)
  final TextOverflow overFlow; // Qué hacer si el texto es muy largo (ej. poner "...")
// final dice este dato se va a recibir una sola vez y, después, nunca más podrá cambiar.
  // CONSTRUCTOR: Es la función que crea el widget y recibe los parámetros
  const BigText({
    super.key,               // Referencia única para que Flutter identifique el widget
    // Con key Le pasa el identificador único de tu widget a la clase padre.
    this.color = const Color(0xFF332d2b), // Color gris oscuro por defecto si no se manda uno
    required this.text,      // 'required' indica que NO puede estar vacío
    this.size = 0,          // Tamaño inicial de 20 (puedes cambiarlo al llamarlo)
    this.overFlow = TextOverflow.ellipsis // Por defecto corta el texto con puntos suspensivos (...)
  });

  // MÉTODO BUILD: Aquí es donde se "dibuja" el widget en la pantalla
  @override
  Widget build(BuildContext context) {
    return Text(
        text,                 // El contenido que escribimos
        maxLines: 1,          // Forzamos a que el título ocupe solo una línea
        overflow: overFlow,   // Aplicamos el recorte si el texto se sale del borde

        // STYLE: Aquí aplicamos el diseño visual (negritas, tamaño, color)
        style: TextStyle(
          color: color,            // Toma el color que definimos arriba
          fontSize: size==0?Dimensions.font20:size,          // Aplica el tamaño (en este caso lo quieres más grande)
          fontWeight: FontWeight.w500, // Equivale a Bold (Negritas)
          fontFamily: 'Roboto',    // Fuente estándar, puedes cambiarla si usas Google Fonts
        )
    );
  }
}