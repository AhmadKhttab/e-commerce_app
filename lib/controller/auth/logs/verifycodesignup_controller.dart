import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/data/datasources/remote/auth/verifycode.dart';
import 'package:e_commerce_app/view/widget/auth/alertdialog.dart';
import 'package:get/get.dart';

abstract class VerifyCodeSignupController extends GetxController {
  gotoSuccessSignup(String verifycodenumber) {}
  resendemail() {}
}

class VerifyCodeSignupControllerImp extends VerifyCodeSignupController {
  Verifycode verifycode = Verifycode(Get.find());
  String? email;
  StatusRequest statusRequest = StatusRequest.none;

  @override
  gotoSuccessSignup(verifycodenumber) async {
    statusRequest = StatusRequest.loading;
    update();
    var response = await verifycode.postData(email!, verifycodenumber);
    print('=====$response======');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        Get.offAllNamed(AppRoute.Successsignup);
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
