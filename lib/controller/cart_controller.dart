import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:e_commerce_app/data/datasources/remote/home/cartdata.dart';
import 'package:e_commerce_app/data/model/cartmodel.dart';
import 'package:e_commerce_app/data/model/cupponmodel.dart';
import 'package:e_commerce_app/view/widget/favourite/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  Future<void> addCart(String itemsid) async {}
  Future<void> removeCart(String itemsid) async {}
  Future<void> viewCart() async {}
  Future<void> resetVariable() async {}
  Future<void> refereshPage() async {}
  Future<void> checkcuppon() async {}
  double getTotalPrice() => 0.0;
  void goToCheckout() {}
}

class CartControllerImp extends CartController {
  final MyServices myServices = Get.find();
  final Cartdata cartdata = Cartdata(Get.find());

  late TextEditingController cupponcontroller;

  StatusRequest statusRequest = StatusRequest.none;

  List<cartModel> data = [];
  int totalitems = 0;
  double totalprice = 0.0;

  cupponModel? cupponmodel;
  int discountcuppon = 0;
  String? cupponname;
  String? cupponid;

  String? _getUserId() => myServices.sharedPref.getString("id");

  @override
  void onInit() {
    cupponcontroller = TextEditingController();
    super.onInit();

    // ✅ لا تجيب السلة إلا إذا فيه مستخدم مسجل دخول
    final uid = _getUserId();
    if (uid != null && uid.isNotEmpty) {
      refereshPage();
    } else {
      statusRequest = StatusRequest.none;
      update();
    }
  }

  @override
  void onClose() {
    cupponcontroller.dispose();
    super.onClose();
  }

  @override
  Future<void> addCart(String itemsid) async {
    final userId = _getUserId();
    if (userId == null || userId.isEmpty) {
      CustomSnackBar.show('Please login first', Icons.warning_amber_rounded);
      Get.toNamed(AppRoute.signin);
      return;
    }

    statusRequest = StatusRequest.loading;
    update();

    final response = await cartdata.addcart(userId, itemsid);
    print('===== $response =====');

    statusRequest = handelingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        CustomSnackBar.show(
          'item add to cart',
          Icons.add_shopping_cart_outlined,
        );
      } else {
        statusRequest = StatusRequest.failure;
      }
    }

    update();
  }

  @override
  Future<void> removeCart(String itemsid) async {
    final userId = _getUserId();
    if (userId == null || userId.isEmpty) {
      CustomSnackBar.show('Please login first', Icons.warning_amber_rounded);
      Get.toNamed(AppRoute.signin);
      return;
    }

    statusRequest = StatusRequest.loading;
    update();

    final response = await cartdata.deletecart(userId, itemsid);
    print('===== $response =====');

    statusRequest = handelingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        CustomSnackBar.show(
          'item delete from cart',
          Icons.remove_shopping_cart_outlined,
        );
      } else {
        statusRequest = StatusRequest.failure;
      }
    }

    update();
  }

  @override
  Future<void> viewCart() async {
    final userId = _getUserId();
    if (userId == null || userId.isEmpty) {
      statusRequest = StatusRequest.none;
      data.clear();
      totalitems = 0;
      totalprice = 0.0;
      update();
      return;
    }

    statusRequest = StatusRequest.loading;
    update();

    data.clear();
    totalitems = 0;
    totalprice = 0.0;

    final response = await cartdata.viewcart(userId);
    print('===== $response =====');

    statusRequest = handelingData(response);

    if (statusRequest == StatusRequest.success &&
        response["status"] == "success") {
      final innerData = response["datacart"]; // ⭐ مهم جدًا

      if (innerData is Map && innerData["data"] is List) {
        final List dataResponse = innerData["data"];

        if (dataResponse.isEmpty) {
          statusRequest = StatusRequest.empty;
          update();
          return;
        }

        data.addAll(dataResponse.map((e) => cartModel.fromJson(e)));

        for (final e in dataResponse) {
          if (e is Map) {
            totalitems += int.tryParse(e['countitems']?.toString() ?? '0') ?? 0;
            totalprice +=
                double.tryParse(e['itemsprice']?.toString() ?? '0') ?? 0.0;
          }
        }

        update();
        return;
      }

      statusRequest = StatusRequest.empty;
      update();
      return;
    }
  }

  @override
  Future<void> resetVariable() async {
    totalprice = 0.0;
    totalitems = 0;
    data.clear();

    discountcuppon = 0;
    cupponname = null;
    cupponid = null;
    cupponmodel = null;
  }

  @override
  Future<void> refereshPage() async {
    await resetVariable();
    await viewCart();
  }

  @override
  Future<void> checkcuppon() async {
    final code = cupponcontroller.text.trim();
    if (code.isEmpty) {
      Get.snackbar("Warning", "Enter coupon code");
      return;
    }

    statusRequest = StatusRequest.loading;
    update();

    final response = await cartdata.checkcuppon(code);
    print('===== $response =====');

    statusRequest = handelingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success' && response['data'] != null) {
        final Map<String, dynamic> dataresponse = Map<String, dynamic>.from(
          response['data'],
        );
        cupponmodel = cupponModel.fromJson(dataresponse);

        discountcuppon =
            int.tryParse(cupponmodel?.cupponDiscount?.toString() ?? "0") ?? 0;
        cupponname = cupponmodel?.cupponName;
        cupponid = cupponmodel?.cupponId;
      } else {
        discountcuppon = 0;
        cupponname = null;
        cupponid = null;
        Get.snackbar("Warning", "Coupon not found");
      }
    }

    update();
  }

  @override
  double getTotalPrice() {
    final discounted = totalprice - (totalprice * discountcuppon / 100);
    return discounted < 0 ? 0 : discounted;
  }

  @override
  void goToCheckout() {
    if (data.isEmpty) {
      CustomSnackBar.show('Cart is empty', Icons.warning_amber_rounded);
      return;
    }

    Get.toNamed(
      AppRoute.checkout,
      arguments: {
        "cupponid": cupponid ?? "0",
        "totalprice": totalprice.toString(),
        "cuppondiscount": discountcuppon.toString(),
      },
    );
  }
}
