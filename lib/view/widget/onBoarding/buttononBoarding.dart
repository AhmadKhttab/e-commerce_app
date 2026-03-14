// ignore_for_file: must_be_immutable

import 'package:e_commerce_app/controller/onBoarding_controller.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class Buttononboarding extends GetView<OnboardingControllerImp> {
  final String text;

  void Function()? onpressed;

  Buttononboarding({super.key, required this.text, required this.onpressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: MaterialButton(
        onPressed: onpressed,
        color: colorApp.primary,
        child: Text(text, style: TextStyle(color: Colors.white)),
      ),
    );
  }
}
