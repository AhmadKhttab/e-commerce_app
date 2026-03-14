import 'package:e_commerce_app/controller/auth/forgetpassword/resetpassword_controller.dart';
import 'package:e_commerce_app/core/class/handelingdataview.dart';

import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/core/function/validinput.dart';
import 'package:e_commerce_app/view/widget/auth/customTextformfiled.dart';

import 'package:e_commerce_app/view/widget/auth/customTitleAuth.dart';
import 'package:e_commerce_app/view/widget/auth/custombodyauth.dart';
import 'package:e_commerce_app/view/widget/auth/custombuttonatuh.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Resetpassword extends StatelessWidget {
  const Resetpassword({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ResetpassworControllerImp());
    return Scaffold(
      backgroundColor: colorApp.white,
      appBar: AppBar(
        title: Text('42'.tr, style: Theme.of(context).textTheme.headlineSmall),
        backgroundColor: colorApp.white,
        centerTitle: true,
      ),
      body: GetBuilder<ResetpassworControllerImp>(
        builder:
            (controller) => HandelingDatRequest(
              statusRequest: controller.statusRequest,
              widget: Form(
                key: controller.formkey,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(height: 10),
                        CustomTitleAuth(title: '43'.tr),
                        SizedBox(height: 20),
                        Custombodyauth(title: '44'.tr),
                        SizedBox(height: 60),
                        Customtextformfield(
                          mycontroller: controller.password,
                          hintText: '32'.tr,
                          labelText: '31'.tr,
                          isPassword: true,
                          suffixIcon: Icons.lock_outline,
                          validator: (value) {
                            return validInpt(value!, 'password', 6, 25);
                          },
                        ),
                        SizedBox(height: 30),
                        Customtextformfield(
                          mycontroller: controller.repassword,
                          hintText: '45'.tr,
                          labelText: '31'.tr,
                          isPassword: true,
                          suffixIcon: Icons.lock_outline,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return '56'.tr;
                            }
                            if (value != controller.password.text) {
                              return '64'.tr;
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 40),
                        Custombuttonatuh(
                          title: '46'.tr,
                          onPressed: () {
                            controller.resetPassword();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
      ),
    );
  }
}
