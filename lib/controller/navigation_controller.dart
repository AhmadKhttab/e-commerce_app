import 'package:e_commerce_app/controller/cart_controller.dart';
import 'package:get/get.dart';

abstract class NavigationController extends GetxController {
  changePage(int currentPage);
  goToBasket();
}

class NavigationControllerImp extends NavigationController {
  int currentPage = 0;
  @override
  changePage(int index) {
    currentPage = index;
    update();
  }

  @override
  goToBasket() {
    CartControllerImp cartControllerImp = Get.find();
    cartControllerImp.refereshPage();
    currentPage = 4;
    update();
  }
}
