// ignore_for_file: non_constant_identifier_names

import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class CheckoutData {
  Crud crud;
  CheckoutData(this.crud);
  Checkout(Map data) async {
    var response = await crud.postData(Applink.checkout, data);
    return response.fold((l) => l, (r) => r);
  }
}
