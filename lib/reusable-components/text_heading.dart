import 'package:flutter/material.dart';

class TextHeading extends StatelessWidget {
  final String text;
  final int fontSize;
  const new({super.key, required this.text, this.fontSize = 24});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize.toDouble(),
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
