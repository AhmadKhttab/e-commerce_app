import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class Mymiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  MyServices myservices = Get.find();
  @override
  RouteSettings? redirect(String? route) {
    if (myservices.sharedPref.getString('step') == '2') {
      return RouteSettings(name: AppRoute.homescreen);
    }
    if (myservices.sharedPref.getString('step') == '1') {
      return RouteSettings(name: AppRoute.signin);
    }

    return null;
  }
}
