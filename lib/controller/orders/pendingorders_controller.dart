// ignore_for_file: avoid_print

import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:e_commerce_app/data/datasources/remote/orders/pendingorders.dart';
import 'package:e_commerce_app/data/model/ordersmodel.dart';
import 'package:get/get.dart';

class PendingordersController extends GetxController {
  getOrders() {}
  deleteOrders(String ordersid) {}
  printTypeOrder(String val) {}
  printMethodType(String val) {}
  printOrderStatus(String val) {}
  refreshOrder() {}
}

class PendingordersControllerImp extends PendingordersController {
  List<ordersModel> data = [];
  late StatusRequest statusRequest;
  MyServices myServices = Get.find();
  PendingordersData pendingordersData = PendingordersData(Get.find());
  @override
  getOrders() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await pendingordersData.getData(
      myServices.sharedPref.getString('id')!,
    );
    print('======== $response ========');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        List listdata = response['data'];
        data.addAll(listdata.map((e) => ordersModel.fromJson(e)));
        update();
      } else {
        StatusRequest.failure;
        update();
        return;
      }
    }
    update();
  }

  @override
  deleteOrders(String ordersid) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await pendingordersData.deleteData(ordersid);
    print('======== $response ========');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        refreshOrder();
      } else {
        StatusRequest.failure;
        update();
        return;
      }
    }
    update();
  }

  @override
  String printTypeOrder(String val) {
    if (val == "0") {
      return ("Delivery");
    } else {
      return ("Recive");
    }
  }

  @override
  String printMethodType(String val) {
    if (val == "0") {
      return ("Cash on Delivery");
    } else {
      return ("Card payment");
    }
  }

  @override
  String printOrderStatus(String val) {
    if (val == "0") {
      return ("Await approval");
    } else if (val == "1") {
      return ("Order is being Prepare");
    } else if (val == "2") {
      return ("Ready to picked up");
    } else if (val == "3") {
      return ("On the way");
    } else {
      return ("Archive");
    }
  }

  @override
  void onInit() {
    getOrders();
    super.onInit();
  }

  @override
  refreshOrder() {
    getOrders();
  }
}
