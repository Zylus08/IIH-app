import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/core/theme/app_pallete.dart';

class Button extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final int borderRadius;
  final FontWeight? fontWeight;
  final double? borderWidth;
  const Button({
    super.key,
    required this.text,
    this.onPressed,
    required this.borderRadius,
    this.fontWeight,
    this.borderWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: SizedBox(
        width: double.infinity,
        height: 48,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius.toDouble()),
              side: BorderSide(color: AppPallete.borderColor, width: borderWidth ?? 2.0),
            ),
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 20),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 16,
              fontWeight: fontWeight ?? FontWeight.w700,
              fontFamily: 'JakartaSans',
            ),
          ),
        ),
      ),
    );
  }
}
