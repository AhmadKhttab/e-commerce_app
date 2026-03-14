// ignore_for_file: must_be_immutable

import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class Customhaveaccount extends StatelessWidget {
  Customhaveaccount({
    super.key,
    required this.titleone,
    required this.titletwo,
    required this.onPressed,
  });
  final String titleone;
  final String titletwo;
  void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          titleone,
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        TextButton(
          onPressed: onPressed,
          child: Text(
            titletwo,
            style: TextStyle(
              fontSize: 17,
              color: colorApp.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
