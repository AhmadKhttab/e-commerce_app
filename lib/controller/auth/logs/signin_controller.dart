// ignore_for_file: avoid_types_as_parameter_names

import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:e_commerce_app/data/datasources/remote/auth/signin.dart';
import 'package:e_commerce_app/view/widget/auth/alertdialog.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class SigninController extends GetxController {
  Future<void> signin() async {}
  void forgetPassword() {}
  void signup() {}
  void resendemail() {}
}

class SigninControllerImp extends SigninController {
  late TextEditingController email;
  late TextEditingController password;

  final MyServices myServices = Get.find();
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();

  StatusRequest statusRequest = StatusRequest.none;
  final SigninData signinData = SigninData(Get.find());

  @override
  Future<void> signin() async {
    if (!(formkey.currentState?.validate() ?? false)) return;

    statusRequest = StatusRequest.loading;
    update();

    final response = await signinData.postData(
      email.text.trim(),
      password.text.trim(),
    );
    print('=====$response=====');

    statusRequest = handelingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        final data = response['data'];

        if (data == null || data is! Map) {
          statusRequest = StatusRequest.failure;
          update();
          return;
        }

        final userApprove = data['users_approve']?.toString() ?? "0";
        final newUserId = data['users_id']?.toString();

        if (newUserId == null || newUserId.isEmpty) {
          statusRequest = StatusRequest.failure;
          update();
          return;
        }

        if (userApprove == "1") {
          myServices.sharedPref.setString('step', '2');

          myServices.sharedPref.setString('id', newUserId);
          myServices.sharedPref.setString(
            'username',
            data['users_name']?.toString() ?? "",
          );
          myServices.sharedPref.setString(
            'email',
            data['users_email']?.toString() ?? "",
          );
          myServices.sharedPref.setString(
            'phone',
            data['users_phone']?.toString() ?? "",
          );

          await FirebaseMessaging.instance.subscribeToTopic("users");
          await FirebaseMessaging.instance.subscribeToTopic("users$newUserId");

          Get.offAllNamed(AppRoute.homescreen);
        } else {
          Get.toNamed(
            AppRoute.Verifycodesignup,
            arguments: {"email": email.text.trim()},
          );
        }
      } else {
        Get.dialog(CustomAlertDialog(title: '59'.tr, middleText: '60'.tr));
        statusRequest = StatusRequest.failure;
      }
    }

    update();
  }

  @override
  void forgetPassword() {
    Get.toNamed(AppRoute.fogetpassword);
  }

  @override
  void signup() {
    Get.offAllNamed(AppRoute.signup);
  }

  @override
  void onInit() {
    email = TextEditingController();
    password = TextEditingController();

    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }
}
