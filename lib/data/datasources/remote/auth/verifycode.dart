import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class Verifycode {
  Crud crud;
  Verifycode(this.crud);
  postData(String email, String verifycode) async {
    var response = await crud.postData(Applink.verifycode, {
      'email': email,
      'verifycode': verifycode,
    });
    return response.fold((l) => l, (r) => r);
  }

  resendemail(String email) async {
    var response = await crud.postData(Applink.resendemail, {'email': email});
    return response.fold((l) => l, (r) => r);
  }
}
