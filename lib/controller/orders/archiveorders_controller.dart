// ignore_for_file: avoid_print

import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:e_commerce_app/data/datasources/remote/orders/archivedata.dart';
import 'package:e_commerce_app/data/model/ordersmodel.dart';
import 'package:get/get.dart';

class ArchiveordersController extends GetxController {
  getOrders() {}
  printTypeOrder(String val) {}
  printMethodType(String val) {}
  printOrderStatus(String val) {}
  refreshOrder() {}
  submitRating(String id, double rating, String comment) {}
}

class ArchiveordersControllerImp extends ArchiveordersController {
  List<ordersModel> data = [];
  late StatusRequest statusRequest;
  MyServices myServices = Get.find();
  archiveData archivedata = archiveData(Get.find());
  @override
  getOrders() async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await archivedata.getData(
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

  @override
  submitRating(String id, double rating, String comment) async {
    data.clear();
    statusRequest = StatusRequest.loading;
    update();
    var response = await archivedata.ratingData(id, rating.toString(), comment);
    print('======== $response ========');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        getOrders();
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
