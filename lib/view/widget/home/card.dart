import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';

class widgetCard extends StatelessWidget {
  final String title;
  final String subtitle;
  const widgetCard({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          alignment: Alignment.center,
          height: 150,
          decoration: BoxDecoration(
            color: colorApp.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          child: ListTile(
            title: Text(title),
            titleTextStyle: TextStyle(fontSize: 20, color: colorApp.white),
            subtitle: Text(subtitle),
            subtitleTextStyle: TextStyle(fontSize: 30, color: colorApp.white),
          ),
        ),
        Positioned(
          top: -20,
          right: -20,
          child: Container(
            height: 160,
            width: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(160),
              color: colorApp.second,
            ),
          ),
        ),
      ],
    );
  }
}
