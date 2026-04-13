
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../components/dimensions.dart'; // Importante: Da acceso a colores y estilos de texto

// Definimos una clase personalizada que HEREDA de StatelessWidget (un widget que no cambia de estado)
class SmallText extends StatelessWidget {

  // VARIABLES DE CONFIGURACIÓN (Propiedades del Widget)
  // tipo de variable , tipo de dato, nombre de variable.
  Color? color;         // Color opcional (si no se envía, usará uno por defecto)
  final String text;          // El texto que se va a mostrar (obligatorio)
  final double size;          // Tamaño de la fuente (con valor inicial)
  double height;
// final dice este dato se va a recibir una sola vez y, después, nunca más podrá cambiar.
  // CONSTRUCTOR: Es la función que crea el widget y recibe los parámetros
    SmallText({
    super.key,               // Referencia única para que Flutter identifique el widget
    // Con key Le pasa el identificador único de tu widget a la clase padre.
    this.color = const Color(0xFF545454), // Color gris oscuro por defecto si no se manda uno
    required this.text,      // 'required' indica que NO puede estar vacío
    this.size =  12,          // Tamaño inicial de 20 (puedes cambiarlo al llamarlo)
    this.height=1.2,
  });

  // MÉTODO BUILD: Aquí es donde se "dibuja" el widget en la pantalla
  @override
  Widget build(BuildContext context) {
    return Text(
        text,                 // El contenido que escribimos
        maxLines: 1,          // Forzamos a que el título ocupe solo una línea


        // STYLE: Aquí aplicamos el diseño visual (negritas, tamaño, color)
        style: TextStyle(
          color: color,            // Toma el color que definimos arriba
          fontSize: size,          // Aplica el tamaño (en este caso lo quieres más grande
          height: height,
          fontFamily: 'Roboto',    // Fuente estándar, puedes cambiarla si usas Google Fonts
        )
    );
  }
}