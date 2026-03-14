import 'package:e_commerce_app/controller/auth/logs/signup_controller.dart';
import 'package:e_commerce_app/core/class/handelingdataview.dart';

import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/core/function/alertexitapp.dart';
import 'package:e_commerce_app/core/function/validinput.dart';
import 'package:e_commerce_app/view/widget/auth/customTextformfiled.dart';

import 'package:e_commerce_app/view/widget/auth/customTitleAuth.dart';
import 'package:e_commerce_app/view/widget/auth/custombodyauth.dart';
import 'package:e_commerce_app/view/widget/auth/custombuttonatuh.dart';
import 'package:e_commerce_app/view/widget/auth/customhaveaccount.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SignupControllerImp());
    return Scaffold(
      backgroundColor: colorApp.white,
      appBar: AppBar(
        title: Text('22'.tr, style: Theme.of(context).textTheme.headlineSmall),
        backgroundColor: colorApp.white,
        centerTitle: true,
      ),
      body: WillPopScope(
        onWillPop: alertExitApp,
        child: GetBuilder<SignupControllerImp>(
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
                          CustomTitleAuth(title: '23'.tr),
                          SizedBox(height: 20),
                          Custombodyauth(title: '24'.tr),
                          SizedBox(height: 45),
                          Customtextformfield(
                            mycontroller: controller.username,
                            hintText: '26'.tr,
                            labelText: '25'.tr,
                            suffixIcon: Icons.person_2_outlined,
                            validator: (value) {
                              return validInpt(value!, 'username', 5, 25);
                            },
                          ),
                          SizedBox(height: 20),
                          Customtextformfield(
                            keyboardType: TextInputType.emailAddress,
                            mycontroller: controller.email,
                            hintText: '28'.tr,
                            labelText: '27'.tr,
                            suffixIcon: Icons.email_outlined,
                            validator: (value) {
                              return validInpt(value!, 'email', 5, 25);
                            },
                          ),
                          SizedBox(height: 20),
                          Customtextformfield(
                            keyboardType: TextInputType.phone,
                            mycontroller: controller.phone,
                            hintText: '30'.tr,
                            labelText: '29'.tr,
                            suffixIcon: Icons.phone_android_outlined,
                            validator: (value) {
                              return validInpt(value!, 'phone', 7, 25);
                            },
                          ),
                          SizedBox(height: 20),
                          Customtextformfield(
                            mycontroller: controller.password,
                            isPassword: true,
                            hintText: '32'.tr,
                            labelText: '31'.tr,
                            suffixIcon: Icons.lock_outline,
                            validator: (value) {
                              return validInpt(value!, 'password', 5, 25);
                            },
                          ),
                          SizedBox(height: 10),

                          SizedBox(height: 40),
                          Custombuttonatuh(
                            title: '33'.tr,
                            onPressed: () {
                              controller.signup();
                            },
                          ),
                          SizedBox(height: 30),
                          Customhaveaccount(
                            titleone: '34'.tr,
                            titletwo: '35'.tr,
                            onPressed: () {
                              controller.goToSignIn();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
        ),
      ),
    );
  }
}
