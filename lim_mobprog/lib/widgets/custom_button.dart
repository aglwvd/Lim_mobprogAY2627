
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final Color outlineColor;
  final VoidCallback onPressed;

  const CustomButton({
    super.key,
    required this.buttonType,
    required this.buttonName,
    this.fontColor = Colors.black,
    this.outlineColor = Colors.black,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final buttonText = Text(
      buttonName,
      style: TextStyle(
        color: fontColor,
        fontSize: 12,
      ),
    );

    final buttonStyle = ButtonStyle(
      padding: WidgetStateProperty.all(
        const EdgeInsets.symmetric(
          horizontal: 30,
          vertical: 12,
        ),
      ),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
      ),
    );

    switch (buttonType.toLowerCase()) {
      case 'outlined':
        return OutlinedButton(
          onPressed: onPressed,
          style: buttonStyle.copyWith(
            side: WidgetStateProperty.all(
              BorderSide(color: outlineColor),
            ),
          ),
          child: buttonText,
        );

      case 'text':
        return TextButton(
          onPressed: onPressed,
          style: buttonStyle,
          child: buttonText,
        );

      default:
        return ElevatedButton(
          onPressed: onPressed,
          style: buttonStyle.copyWith(
            backgroundColor: WidgetStateProperty.all(
              outlineColor,
            ),
          ),
          child: buttonText,
        );
    }
  }
}
