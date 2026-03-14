import 'package:e_commerce_app/controller/checkout_controller.dart';
import 'package:e_commerce_app/core/constant/colors.dart';

import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class Custombottomnavbarcheckout extends StatelessWidget {
  const Custombottomnavbarcheckout({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GetBuilder<CheckoutControllerImp>(
          builder:
              (controller) => Container(
                margin: EdgeInsets.symmetric(horizontal: 20),

                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    controller.checkout();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorApp.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "CHECKOUT",
                    style: TextStyle(fontSize: 16, color: colorApp.white),
                  ),
                ),
              ),
        ),
        SizedBox(height: 40),
      ],
    );
  }
}
