import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/data/datasources/remote/auth/verifycode.dart';
import 'package:e_commerce_app/data/datasources/remote/forgetpassword/verifycodereset.dart';
import 'package:e_commerce_app/view/widget/auth/alertdialog.dart';
import 'package:get/get.dart';

abstract class VerifycodeController extends GetxController {
  checkCode(String verifycode) {}
  resendemail() {}
}

class VerifycodeControllerImp extends VerifycodeController {
  String? email;
  Verifycode verifycode = Verifycode(Get.find());
  StatusRequest statusRequest = StatusRequest.none;
  VerifycoderesetData verifycoderesetData = VerifycoderesetData(Get.find());
  @override
  checkCode(verifycode) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await verifycoderesetData.postData(email!, verifycode);
    print('=====$response=====');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        Get.toNamed(AppRoute.resetpassword, arguments: {'email': email});
      } else {
        Get.dialog(CustomAlertDialog(title: '59'.tr, middleText: '62'.tr));
        statusRequest = StatusRequest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    email = Get.arguments['email'];
    super.onInit();
  }

  @override
  resendemail() {
    verifycode.resendemail(email!);
  }
}
