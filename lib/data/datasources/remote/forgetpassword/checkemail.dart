import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class CheckemailData {
  Crud crud;
  CheckemailData(this.crud);
  postData(String email) async {
    var response = await crud.postData(Applink.checkemail, {'email': email});
    return response.fold((l) => l, (r) => r);
  }
}
