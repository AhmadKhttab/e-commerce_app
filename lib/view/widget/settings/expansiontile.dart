// ignore_for_file: camel_case_types, must_be_immutable

import 'package:e_commerce_app/controller/setting_controller.dart';
import 'package:e_commerce_app/core/constant/colors.dart';

import 'package:e_commerce_app/core/constant/imageasset.dart';
import 'package:e_commerce_app/core/constant/routes.dart';
import 'package:e_commerce_app/core/services/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class customExpansiontile extends StatelessWidget {
  customExpansiontile({super.key});
  MyServices myServices = Get.find();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<SettingControllerImp>(
      builder:
          (controller) => ExpansionTile(
            initiallyExpanded: controller.generalsettings,
            title: Text(
              'General Settings',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            children: [
              ListTile(
                leading: CircleAvatar(
                  radius: 30,
                  backgroundImage: AssetImage(imageAsset.person),
                ),
                title: Text('${myServices.sharedPref.getString('username')}'),
                subtitle: Text('Edit Your Profile'),
                onTap: () {},
              ),
              SwitchListTile(
                title: Text('Push Notifications'),
                activeThumbColor: colorApp.primary,
                value: controller.notifications,
                onChanged: (val) {
                  controller.pushNotificationsEnabled(val);
                },
              ),
              SwitchListTile(
                title: Text('Dark Mode'),
                activeThumbColor: colorApp.primary,
                value: controller.darkmode,
                onChanged: (val) {
                  controller.darkModeEnabled(val);
                },
              ),
              ListTile(
                title: Text('Address Settings'),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Get.toNamed(AppRoute.viewaddress);
                },
              ),
            ],
          ),
    );
  }
}
