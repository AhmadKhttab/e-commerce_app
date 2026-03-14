import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

// ignore: camel_case_types
class signupData {
  Crud crud;
  signupData(this.crud);
  postData(String username, String password, String email, String phone) async {
    var response = await crud.postData(Applink.signup, {
      'username': username,
      'password': password,
      'email': email,
      'phone': phone,
    });
    return response.fold((l) => l, (r) => r);
  }
}
