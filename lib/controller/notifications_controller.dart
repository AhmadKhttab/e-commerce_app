import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:e_commerce_app/data/datasources/remote/home/notficationsdata.dart';
import 'package:get/get.dart';

class NotificationsController extends GetxController {
  getNotiData() {}
}

class NotificationsControllerImp extends NotificationsController {
  List data = [];
  StatusRequest statusRequest = StatusRequest.none;
  MyServices myservices = Get.find();
  Notficationsdata notficationsdata = Notficationsdata(Get.find());

  @override
  void onInit() {
    getNotiData();
    super.onInit();
  }

  getNotiData() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await notficationsdata.getData(
      myservices.sharedPref.getString('id')!,
    );
    print('======== $response ========');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        data.addAll(response['data']);
        update();
      } else {
        StatusRequest.failure;
        update();
        return;
      }
    }
    update();
  }
}
