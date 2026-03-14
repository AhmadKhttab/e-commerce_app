import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/middleware/mymiddleware.dart';
import 'package:e_commerce_app/view/screen/address/addaddress.dart';
import 'package:e_commerce_app/view/screen/address/editaddress.dart';
import 'package:e_commerce_app/view/screen/address/viewaddress.dart';

import 'package:e_commerce_app/view/screen/auth/forgetpassword/forgetpassword.dart';
import 'package:e_commerce_app/view/screen/auth/forgetpassword/resetpassword.dart';
import 'package:e_commerce_app/view/screen/auth/forgetpassword/verifycodesignup.dart';
import 'package:e_commerce_app/view/screen/auth/onBoarding_screen.dart';
import 'package:e_commerce_app/view/screen/auth/logs/signin.dart';
import 'package:e_commerce_app/view/screen/auth/logs/signup.dart';
import 'package:e_commerce_app/view/screen/auth/success/successforgetpassword.dart';
import 'package:e_commerce_app/view/screen/auth/success/successsignup.dart';
import 'package:e_commerce_app/view/screen/auth/forgetpassword/verifycode.dart';
import 'package:e_commerce_app/view/screen/cartscreen.dart';
import 'package:e_commerce_app/view/screen/checkout.dart';
import 'package:e_commerce_app/view/screen/favouritescreen.dart';
import 'package:e_commerce_app/view/screen/itemsscreen.dart';

import 'package:e_commerce_app/view/screen/navigation.dart';
import 'package:e_commerce_app/view/screen/notificationscreen.dart';
import 'package:e_commerce_app/view/screen/offersscreen.dart';
import 'package:e_commerce_app/view/screen/orders/archiveordersscreen.dart';
import 'package:e_commerce_app/view/screen/orders/detailsordersscreen.dart';
import 'package:e_commerce_app/view/screen/orders/pendingordersscreen.dart';
import 'package:e_commerce_app/view/screen/productdetailsscreen.dart';
import 'package:e_commerce_app/view/screen/profilescreen.dart';

import 'package:get/get_navigation/src/routes/get_route.dart';

List<GetPage<dynamic>>? getPages = [
  GetPage(
    name: '/',
    page: () => OnboardingScreen(),
    middlewares: [Mymiddleware()],
  ),
  //   AUTH
  GetPage(name: AppRoute.signin, page: () => SigninScreen()),
  GetPage(name: AppRoute.signup, page: () => SignupScreen()),
  GetPage(name: AppRoute.fogetpassword, page: () => Forgetpassword()),
  GetPage(name: AppRoute.Verifycode, page: () => Verifycode()),
  GetPage(name: AppRoute.resetpassword, page: () => Resetpassword()),
  GetPage(name: AppRoute.Successsignup, page: () => Successsignup()),
  GetPage(
    name: AppRoute.Successsforgetpassword,
    page: () => Successforgetpassword(),
  ),
  GetPage(name: AppRoute.Verifycodesignup, page: () => Verifycodesignup()),
  // HOME
  GetPage(name: AppRoute.homescreen, page: () => Navigation()),
  GetPage(name: AppRoute.profilescreen, page: () => Profilescreen()),
  GetPage(name: AppRoute.favouritescreen, page: () => FavouriteScreen()),
  GetPage(name: AppRoute.itemsscreen, page: () => Itemsscreen()),

  GetPage(
    name: AppRoute.Productdetailsscreen,
    page: () => Productdetailsscreen(),
  ),
  GetPage(name: AppRoute.cartscreen, page: () => CartScreen()),
  GetPage(name: AppRoute.notificationsscreen, page: () => Notificationscreen()),
  GetPage(name: AppRoute.offersscreen, page: () => OffersScreen()),

  //ADDRESS
  GetPage(name: AppRoute.viewaddress, page: () => Viewaddress()),
  GetPage(name: AppRoute.addaddress, page: () => Addaddress()),
  GetPage(name: AppRoute.editaddress, page: () => Editaddress()),

  //ORDERS
  GetPage(name: AppRoute.checkout, page: () => Checkout()),
  GetPage(name: AppRoute.pending, page: () => orderPendingscreen()),
  GetPage(name: AppRoute.detailsorder, page: () => detailsOrdersScreen()),
  GetPage(name: AppRoute.archive, page: () => archiveOrdersScreen()),
];
