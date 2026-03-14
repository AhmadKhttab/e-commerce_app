import 'package:e_commerce_app/controller/auth/logs/verifycodesignup_controller.dart';
import 'package:e_commerce_app/core/class/handelingdataview.dart';

import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/view/widget/auth/customTitleAuth.dart';
import 'package:e_commerce_app/view/widget/auth/custombodyauth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';

class Verifycodesignup extends StatelessWidget {
  const Verifycodesignup({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(VerifyCodeSignupControllerImp());
    return Scaffold(
      backgroundColor: colorApp.white,
      appBar: AppBar(
        title: Text('40'.tr, style: Theme.of(context).textTheme.headlineSmall),
        backgroundColor: colorApp.white,
        centerTitle: true,
      ),
      body: GetBuilder<VerifyCodeSignupControllerImp>(
        builder:
            (controller) => HandelingDatRequest(
              statusRequest: controller.statusRequest,
              widget: Padding(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 50),
                      CustomTitleAuth(title: '37'.tr),
                      SizedBox(height: 20),
                      Custombodyauth(title: '41'.tr),
                      SizedBox(height: 15),
                      Text(controller.email!, style: TextStyle(fontSize: 15)),
                      SizedBox(height: 20),

                      OtpTextField(
                        numberOfFields: 5,
                        fieldWidth: 50,
                        borderRadius: BorderRadius.circular(20),
                        borderColor: colorApp.primary,
                        fillColor: colorApp.primary,
                        cursorColor: colorApp.primary,
                        showFieldAsBox: true,

                        onSubmit: (String verifycodenumber) {
                          controller.gotoSuccessSignup(verifycodenumber);
                        },
                      ),
                      SizedBox(height: 30),
                      InkWell(
                        onTap: () {
                          controller.resendemail();
                        },
                        child: Text(
                          'Resend verifycode',
                          style: TextStyle(color: colorApp.red),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
      ),
    );
  }
}
