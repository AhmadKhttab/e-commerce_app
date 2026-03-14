// ignore_for_file: non_constant_identifier_names

import 'package:e_commerce_app/view/screen/cartscreen.dart';
import 'package:e_commerce_app/view/screen/homescreen.dart';
import 'package:e_commerce_app/view/screen/offersscreen.dart';
import 'package:e_commerce_app/view/screen/profilescreen.dart';
import 'package:e_commerce_app/view/screen/settingscreen.dart';
import 'package:flutter/cupertino.dart';

class listApp {
  List<IconData> Icons = [
    CupertinoIcons.home,
    CupertinoIcons.alt,
    CupertinoIcons.profile_circled,
    CupertinoIcons.settings,
  ];
  List<Widget> pages = [
    Homescreen(),
    OffersScreen(),
    Profilescreen(),
    SettingsScreen(),
    CartScreen(),
  ];
}
