import 'package:flutter/material.dart';

class Text16 extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  const Text16({super.key, required this.text, this.fontSize = 16, this.fontWeight = FontWeight.w400, required this.color, this.textAlign});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        fontFamily: 'JakartaSans',
        fontWeight: fontWeight,
        fontSize: fontSize,
      ),
    );
  }
}
