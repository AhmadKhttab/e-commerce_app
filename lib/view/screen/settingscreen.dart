import 'package:e_commerce_app/controller/setting_controller.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/view/widget/settings/customlisttile.dart';
import 'package:e_commerce_app/view/widget/settings/expansiontile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SettingControllerImp());
    return SafeArea(
      child: Scaffold(
        body: GetBuilder<SettingControllerImp>(
          builder:
              (controller) => ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  customExpansiontile(),
                  Divider(),
                  Customlisttile(
                    colorIcon: const Color.fromARGB(221, 41, 41, 41),
                    onTap: () {
                      controller.goToOrderPendingScreen();
                    },
                    text: 'Orders',
                    leadingicon: Icons.contact_mail,
                  ),
                  Customlisttile(
                    colorIcon: const Color.fromARGB(221, 41, 41, 41),
                    onTap: () {
                      controller.goToOrderArchiveScreen();
                    },
                    text: 'Archive',
                    leadingicon: Icons.card_travel,
                  ),
                  Customlisttile(
                    colorIcon: const Color.fromARGB(221, 41, 41, 41),
                    onTap: () {},
                    text: 'About Us',
                    leadingicon: Icons.contact_mail,
                  ),
                  Customlisttile(
                    colorIcon: const Color.fromARGB(221, 41, 41, 41),
                    onTap: () async {
                      await launchUrl(Uri.parse("tel:+963-995-682-597"));
                    },
                    text: 'Contact Us',
                    leadingicon: Icons.call,
                  ),
                  Customlisttile(
                    colorIcon: colorApp.red,
                    onTap: () {
                      controller.logout();
                    },
                    text: 'Log out',
                    leadingicon: Icons.logout,
                  ),
                ],
              ),
        ),
      ),
    );
  }
}
