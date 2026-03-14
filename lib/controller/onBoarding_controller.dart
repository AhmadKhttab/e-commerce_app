import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:e_commerce_app/data/datasources/static/static.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class OnboardingController extends GetxController {
  next();
  skip();
  pageChanged(int index);
}

class OnboardingControllerImp extends OnboardingController {
  late PageController pageController;
  int currentPage = 0;

  MyServices myservices = Get.find();
  @override
  next() {
    if (currentPage > onBoardingList.length - 2) {
      myservices.sharedPref.setString('step', '1');
      Get.offNamed(AppRoute.signin);
    } else {
      currentPage++;

      pageController.animateToPage(
        currentPage,
        duration: Duration(microseconds: 900),
        curve: Curves.easeIn,
      );
    }
  }

  @override
  pageChanged(index) {
    currentPage = index;
    update();
  }

  @override
  skip() {
    myservices.sharedPref.setString('step', '1');
    Get.offNamed(AppRoute.signin);
  }

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();
  }
}
