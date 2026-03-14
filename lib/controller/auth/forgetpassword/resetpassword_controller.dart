import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/data/datasources/remote/forgetpassword/resetpassword.dart';
import 'package:e_commerce_app/view/widget/auth/alertdialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class ResetpassworController extends GetxController {
  resetPassword() {}
}

class ResetpassworControllerImp extends ResetpassworController {
  String? email;
  StatusRequest statusRequest = StatusRequest.none;
  ResetpasswordData resetpasswordData = ResetpasswordData(Get.find());
  late TextEditingController password;
  late TextEditingController repassword;
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  @override
  resetPassword() async {
    if (formkey.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await resetpasswordData.postData(email!, password.text);
      print('=====$response=====');
      statusRequest = handelingData(response);
      if (statusRequest == StatusRequest.success) {
        if (response['status'] == 'success') {
          Get.toNamed(AppRoute.Successsforgetpassword);
        } else {
          Get.dialog(CustomAlertDialog(title: '59'.tr, middleText: '64'.tr));
          statusRequest = StatusRequest.failure;
        }
      }
      update();
    }
  }

  @override
  void onInit() {
    email = Get.arguments['email'];
    password = TextEditingController();
    repassword = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    password.dispose();
    repassword.dispose();
    super.dispose();
  }
}
