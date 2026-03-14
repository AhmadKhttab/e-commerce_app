import 'package:e_commerce_app/controller/auth/logs/success_controller.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/view/widget/auth/custombuttonatuh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Successforgetpassword extends StatelessWidget {
  const Successforgetpassword({super.key});

  @override
  Widget build(BuildContext context) {
    SuccessControllerImp controller = Get.put(SuccessControllerImp());
    return Scaffold(
      appBar: AppBar(
        title: Text('47'.tr, style: Theme.of(context).textTheme.headlineSmall),
        backgroundColor: colorApp.white,
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.all(15),
        child: Column(
          children: [
            Center(
              child: Icon(
                Icons.check_circle_outline,
                size: 200,
                color: colorApp.primary,
              ),
            ),
            SizedBox(height: 30),
            Text('48'.tr, style: TextTheme.of(context).headlineMedium),
            SizedBox(height: 30),
            Text('49'.tr, style: TextTheme.of(context).headlineSmall),
            Spacer(),
            Custombuttonatuh(
              title: '50'.tr,
              onPressed: () {
                controller.goToLogin();
              },
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
