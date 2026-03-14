import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class widgetText extends StatelessWidget {
  const widgetText({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: colorApp.primary,
        ),
      ),
    );
  }
}
