import 'package:e_commerce_app/controller/onBoarding_controller.dart';
import 'package:e_commerce_app/data/datasources/static/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Dotsonboarding extends StatelessWidget {
  const Dotsonboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnboardingControllerImp>(
      builder:
          (controller) => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ...List.generate(
                onBoardingList.length,
                (index) => AnimatedContainer(
                  margin: EdgeInsets.only(right: 10),
                  duration: Duration(milliseconds: 900),
                  width: controller.currentPage == index ? 20 : 7,
                  height: 7,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
    );
  }
}
