import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/data/datasources/remote/auth/signup.dart';
import 'package:e_commerce_app/view/widget/auth/alertdialog.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

abstract class SignupController extends GetxController {
  signup() {}
  goToSignIn() {}
}

class SignupControllerImp extends SignupController {
  late TextEditingController username;
  late TextEditingController email;
  late TextEditingController phone;
  late TextEditingController password;
  GlobalKey<FormState> formkey = GlobalKey<FormState>();
  StatusRequest statusRequest = StatusRequest.none;
  List data = [];
  signupData signupdata = signupData(Get.find());
  @override
  signup() async {
    if (formkey.currentState!.validate()) {
      statusRequest = StatusRequest.loading;
      update();
      var response = await signupdata.postData(
        username.text,
        password.text,
        email.text,
        phone.text,
      );
      print('=====$response=====');
      statusRequest = handelingData(response);
      if (statusRequest == StatusRequest.success) {
        if (response['status'] == 'success') {
          Get.offAllNamed(
            AppRoute.Verifycodesignup,
            arguments: {'email': email.text},
          );
        } else {
          Get.dialog(CustomAlertDialog(title: '59'.tr, middleText: '61'.tr));
          statusRequest = StatusRequest.failure;
        }
      }
      update();
    }
  }

  @override
  goToSignIn() {
    Get.offAllNamed(AppRoute.signin);
  }

  @override
  void onInit() {
    username = TextEditingController();
    email = TextEditingController();
    phone = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    username.dispose();
    email.dispose();
    phone.dispose();
    password.dispose();
    super.dispose();
  }
}
