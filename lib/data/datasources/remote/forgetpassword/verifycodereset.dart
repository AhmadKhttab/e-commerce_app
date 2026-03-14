import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class VerifycoderesetData {
  Crud crud;
  VerifycoderesetData(this.crud);
  postData(String email, String verifycode) async {
    var response = await crud.postData(Applink.verifycodereset, {
      'email': email,
      'verifycode': verifycode,
    });
    return response.fold((l) => l, (r) => r);
  }
}
