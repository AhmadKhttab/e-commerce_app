import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class ResetpasswordData {
  Crud crud;
  ResetpasswordData(this.crud);
  postData(String email, String password) async {
    var response = await crud.postData(Applink.resetpasssword, {
      'email': email,
      'password': password,
    });
    return response.fold((l) => l, (r) => r);
  }
}
