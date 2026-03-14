import 'package:e_commerce_app/controller/auth/forgetpassword/forgetpassword_controller.dart';
import 'package:e_commerce_app/core/class/handelingdataview.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/core/function/validinput.dart';
import 'package:e_commerce_app/view/widget/auth/customTextformfiled.dart';
import 'package:e_commerce_app/view/widget/auth/customTitleAuth.dart';
import 'package:e_commerce_app/view/widget/auth/custombodyauth.dart';
import 'package:e_commerce_app/view/widget/auth/custombuttonatuh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Forgetpassword extends StatelessWidget {
  const Forgetpassword({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ForgetpasswordControllerImp());
    return Scaffold(
      backgroundColor: colorApp.white,
      appBar: AppBar(
        title: Text('36'.tr, style: Theme.of(context).textTheme.headlineSmall),
        backgroundColor: colorApp.white,
        centerTitle: true,
      ),
      body: GetBuilder<ForgetpasswordControllerImp>(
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
                        SizedBox(height: 50),
                        CustomTitleAuth(title: '52'.tr),
                        SizedBox(height: 20),
                        Custombodyauth(title: '38'.tr),
                        SizedBox(height: 45),
                        Customtextformfield(
                          mycontroller: controller.email,
                          hintText: '14'.tr,
                          labelText: '15'.tr,
                          suffixIcon: Icons.email_outlined,
                          validator: (value) {
                            return validInpt(value!, 'email', 5, 25);
                          },
                        ),
                        SizedBox(height: 50),

                        Custombuttonatuh(
                          title: '39'.tr,
                          onPressed: () {
                            controller.checkEmail();
                          },
                        ),
                        SizedBox(height: 30),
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
