// ignore_for_file: file_names

import 'package:e_commerce_app/controller/onBoarding_controller.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/view/widget/onBoarding/buttononBoarding.dart';
import 'package:e_commerce_app/view/widget/onBoarding/dotsonBoarding.dart';
import 'package:e_commerce_app/view/widget/onBoarding/pagesonBoarding.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    OnboardingControllerImp controller = Get.put(OnboardingControllerImp());
    return Scaffold(
      backgroundColor: colorApp.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 7,
              child: Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: SlideronBoarding(),
              ),
            ),
            Expanded(
              flex: 1,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Dotsonboarding(),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Buttononboarding(
                          onpressed: () {
                            controller.skip();
                          },
                          text: '10'.tr,
                        ),
                        Buttononboarding(
                          text: '9'.tr,
                          onpressed: () {
                            controller.next();
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
