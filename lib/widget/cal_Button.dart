import 'package:flutter/material.dart';

class calculatorButton extends StatelessWidget {
  String text;
  Color ? background_color;
  Color ? text_color;
  Color ? stroke_color;
  final VoidCallback onClick;
  calculatorButton({
    super.key,
    required this.onClick,
    this.background_color,
    this.text_color,
    this.stroke_color,
  required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: OutlinedButton(
            style: OutlinedButton.styleFrom(
                padding: EdgeInsets.all(10),
                backgroundColor: background_color ?? Colors.grey[300],
                side: BorderSide(width: 2, color: stroke_color ?? Colors.black),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)
                )
            ),
            onPressed: onClick, child: Text(text, style: TextStyle(
            fontSize: 30,
            color: text_color ?? Colors.black
        ),)),
      ),
    );
  }
}