// ignore_for_file: annotate_overrides

import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

abstract class SettingController extends GetxController {
  onExpansionChanged(bool val) {}
  pushNotificationsEnabled(bool val) {}
  darkModeEnabled(bool val) {}
  logout() {}
  goToOrderPendingScreen() {}
}

class SettingControllerImp extends SettingController {
  bool notifications = true;
  bool darkmode = false;
  bool generalsettings = true;
  MyServices myServices = Get.find();
  @override
  onExpansionChanged(val) {
    generalsettings = val;
  }

  @override
  pushNotificationsEnabled(val) {
    notifications = val;
    update();
  }

  @override
  darkModeEnabled(val) {
    darkmode = val;
    update();
  }

  goToOrderPendingScreen() {
    Get.toNamed(AppRoute.pending);
  }

  goToOrderArchiveScreen() {
    Get.toNamed(AppRoute.archive);
  }

  logout() {
    String userid = myServices.sharedPref.getString("id")!;
    FirebaseMessaging.instance.subscribeToTopic("users");
    FirebaseMessaging.instance.subscribeToTopic("users${userid}");
    myServices.sharedPref.clear();
    Get.offAllNamed(AppRoute.signin);
  }
}
