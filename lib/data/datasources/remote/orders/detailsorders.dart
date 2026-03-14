import 'package:e_commerce_app/core/class/crud.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';

class detailsOrdersData {
  Crud crud;

  detailsOrdersData(this.crud);

  getData(String cartorders) async {
    var response = await crud.postData(Applink.orderdetails, {
      "id": cartorders,
    });
    return response.fold((l) => l, (r) => r);
  }
}
