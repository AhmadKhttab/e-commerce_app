import 'package:e_commerce_app/controller/onBoarding_controller.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/data/datasources/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SlideronBoarding extends GetView<OnboardingControllerImp> {
  const SlideronBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller.pageController,
      onPageChanged: (val) {
        controller.pageChanged(val);
      },
      itemCount: onBoardingList.length,
      itemBuilder:
          (context, index) => Column(
            children: [
              SizedBox(height: 50),
              Text(
                onBoardingList[index].titleText!,
                style: TextStyle(
                  fontSize: 26,
                  color: colorApp.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 80),

              Image.asset(
                onBoardingList[index].image!,
                // width: 250,
                height: Get.width / 1.5,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 80),
              Text(
                onBoardingList[index].bodyText!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  height: 2,
                  fontSize: 17,
                  color: colorApp.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
    );
  }
}
