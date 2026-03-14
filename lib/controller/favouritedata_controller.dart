// ignore_for_file: avoid_print, unrelated_type_equality_checks, override_on_non_overriding_member

import 'package:e_commerce_app/controller/home_controller.dart';
import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:e_commerce_app/data/datasources/remote/home/favouritedataview.dart';
import 'package:e_commerce_app/data/model/favouritemodel.dart';
import 'package:e_commerce_app/view/widget/favourite/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class Favouritedatacontroller extends GetxController {
  getData();
  deleteData(String favid);
  initialData();
  goToFavourite() {}
}

class FavouritedatacontrollerImp extends searchController {
  List<favouritemodel> data = [];
  MyServices myServices = Get.find();
  @override
  StatusRequest statusRequest = StatusRequest.none;
  Favouritedataview favouritedataview = Favouritedataview(Get.find());

  @override
  void onInit() {
    search = TextEditingController();
    initialData();
    super.onInit();
  }

  @override
  getData() async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await favouritedataview.getData(
      myServices.sharedPref.getString('id')!,
    );
    print('===== $response =====');
    statusRequest = handelingData(response);

    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        data.clear();
        data =
            (response['data'] as List)
                .map((e) => favouritemodel.fromJson(e))
                .toList();
      } else {
        statusRequest = StatusRequest.failure;
      }
    }

    update();
  }

  @override
  deleteData(String favid) async {
    statusRequest = StatusRequest.loading;
    update();

    var response = await favouritedataview.deleteData(favid);
    print('===== $response =====');
    statusRequest = handelingData(response);

    if (statusRequest == StatusRequest.success &&
        response['status'] == 'success') {
      data.removeWhere((e) => e.favouriteId == favid);
      await getData();
      CustomSnackBar.show(
        'item removed from favourite',
        Icons.bookmark_remove_outlined,
      );
      update();
    } else {
      statusRequest = StatusRequest.failure;
      update();
    }
  }

  @override
  initialData() {
    getData();
  }

  goToFavourite() {
    Get.toNamed(AppRoute.favouritescreen);
  }
}
