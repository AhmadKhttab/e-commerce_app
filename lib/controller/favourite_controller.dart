// ignore_for_file: override_on_non_overriding_member, avoid_print

import 'package:e_commerce_app/controller/favouritedata_controller.dart';
import 'package:e_commerce_app/core/class/statusrequest.dart';
import 'package:e_commerce_app/core/function/handelingdata.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:e_commerce_app/data/datasources/remote/home/favouritedata.dart';
import 'package:e_commerce_app/view/widget/favourite/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

abstract class FavouriteController extends GetxController {
  addFav(String itemsid) {}
  removefav(String itemsid) {}
}

class FavouriteControllerImp extends FavouriteController {
  Map isFavourite = {};
  // key => items_id
  //value => favourite 0 Or 1

  setFavourite(id, val) {
    isFavourite[id] = val;
    update();
  }

  StatusRequest statusRequest = StatusRequest.none;
  Favouritedata favouritedata = Favouritedata(Get.find());
  MyServices myServices = Get.find();
  FavouritedatacontrollerImp favouritedatacontroller = Get.find();
  @override
  addFav(itemsid) async {
    statusRequest = StatusRequest.loading;
    var response = await favouritedata.addfav(
      myServices.sharedPref.getString('id')!,
      itemsid.toString(),
    );
    print('$response');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        CustomSnackBar.show(
          'item add to favourite',
          Icons.bookmark_add_outlined,
        );
        favouritedatacontroller.getData();
      } else {
        statusRequest = StatusRequest.failure;
        update();
      }
      update();
    }
  }

  @override
  removeFav(itemsid) async {
    statusRequest = StatusRequest.loading;
    var response = await favouritedata.removefav(
      myServices.sharedPref.getString('id')!,
      itemsid.toString(),
    );
    print('$response');
    statusRequest = handelingData(response);
    if (statusRequest == StatusRequest.success) {
      if (response['status'] == 'success') {
        CustomSnackBar.show(
          'item removed from favourite',
          Icons.bookmark_remove_outlined,
        );
        update();
      } else {
        statusRequest = StatusRequest.failure;
        update();
      }
      update();
    }
  }
}
