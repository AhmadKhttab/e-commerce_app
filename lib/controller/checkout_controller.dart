import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:e_commerce_app/data/datasources/remote/home/checkoutdata.dart';
import 'package:e_commerce_app/view/widget/favourite/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutController extends GetxController {}

class CheckoutControllerImp extends CheckoutController {
  StatusRequest statusRequest = StatusRequest.none;

  final CheckoutData checkoutData = Get.put(CheckoutData(Get.find()));
  final MyServices myServices = Get.find();

  String? paymmentMethode;
  String? deliveryMethode;
  String? addressId;

  late String cupponid;
  late String totalprice;
  late String cuppondiscount;

  @override
  void onInit() {
    cupponid = Get.arguments['cupponid'].toString();
    totalprice = Get.arguments['totalprice'].toString();
    cuppondiscount = Get.arguments['cuppondiscount'].toString();
    super.onInit();
  }

  // ================== اختيار الدفع ==================
  void choosePaymentMethode(String val) {
    paymmentMethode = val;
    update();
  }

  // ================== اختيار التوصيل ==================
  void chooseDeliveryType(String val) {
    deliveryMethode = val;
    update();
  }

  // ================== اختيار العنوان ==================
  void chooseShippingAddress(String val) {
    addressId = val;
    update();
  }

  // ================== تنفيذ الطلب ==================
  Future<void> checkout() async {
    // 🔴 تحقق من الدفع
    if (paymmentMethode == null) {
      CustomSnackBar.show('Select Payment Method', Icons.error);
      return;
    }

    // 🔴 تحقق من نوع التوصيل
    if (deliveryMethode == null) {
      CustomSnackBar.show('Select Delivery Type', Icons.error);
      return;
    }

    // 🔴 تحقق من العنوان (مهم جدًا)
    if (addressId == null || addressId!.isEmpty || addressId == "0") {
      CustomSnackBar.show('Select Shipping Address', Icons.error);
      return;
    }

    // 🧪 طباعة للتشخيص
    print("ADDRESS ID SENT = $addressId");

    // ================== تجهيز البيانات ==================
    final Map<String, String> data = {
      "usersid": myServices.sharedPref.getString("id") ?? "",
      "addressid": addressId!,
      "orderstype": deliveryMethode ?? "",
      "pricedelivery": "10",
      "ordersprice": totalprice,
      "cupponid": cupponid,
      "cuppondiscount": cuppondiscount,
      "paymentmethod": paymmentMethode ?? "",
    };

    statusRequest = StatusRequest.loading;
    update();

    final response = await checkoutData.Checkout(data);
    print('======== $response ========');

    statusRequest = handelingData(response);

    // ================== النجاح ==================
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        Get.offAllNamed(AppRoute.homescreen);

        Future.delayed(Duration.zero, () {
          CustomSnackBar.show('Success', Icons.check_circle_outline);
        });

        update();
        return;
      } else {
        statusRequest = StatusRequest.none;
        CustomSnackBar.show('Please try again', Icons.error);
        update();
        return;
      }
    }

    statusRequest = StatusRequest.none;
    CustomSnackBar.show('Something went wrong', Icons.error);
    update();
  }
}
