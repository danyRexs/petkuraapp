import 'package:flutter/cupertino.dart';
import 'package:petkuraapp/components/dimensions.dart';
import 'package:petkuraapp/widgets/small_text.dart';

class IconAndTextWidgets extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color iconColor;
  const IconAndTextWidgets({Key? key,
    required this.icon,
    required this.text,
    required this.iconColor}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: iconColor,size:Dimensions.iconSize12,),
        SizedBox(width:5,),
        SmallText(text: text, ),
      ],
    );
  }
}
