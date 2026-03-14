import 'package:e_commerce_app/controller/checkout_controller.dart';
import 'package:e_commerce_app/core/class/handelingdataview.dart';
import 'package:e_commerce_app/core/constant/imageasset.dart';
import 'package:e_commerce_app/view/widget/checkout/cardaddressmethode.dart';
import 'package:e_commerce_app/view/widget/checkout/carddeliverymethode.dart';
import 'package:e_commerce_app/view/widget/checkout/cardpaymentmethode.dart';
import 'package:e_commerce_app/view/widget/checkout/custombuttonnavbar.dart';
import 'package:e_commerce_app/view/widget/checkout/titlecheckout.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Checkout extends StatelessWidget {
  const Checkout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Checkout')),
      bottomNavigationBar: Custombottomnavbarcheckout(),
      body: GetBuilder<CheckoutControllerImp>(
        init: CheckoutControllerImp(),
        builder:
            (controller) => HandelingDataView(
              statusRequest: controller.statusRequest,
              widget: Container(
                padding: EdgeInsets.all(20),
                child: ListView(
                  children: [
                    // ================= Payment Method =================
                    Titlecheckout(text: 'Choose Payment Method'),
                    SizedBox(height: 10),
                    InkWell(
                      onTap: () => controller.choosePaymentMethode("0"),
                      child: Cardpaymentmethode(
                        text: 'Cash',
                        isActive: controller.paymmentMethode == "0",
                      ),
                    ),
                    SizedBox(height: 10),
                    InkWell(
                      onTap: () => controller.choosePaymentMethode('1'),
                      child: Cardpaymentmethode(
                        text: 'Payment Card',
                        isActive: controller.paymmentMethode == "1",
                      ),
                    ),

                    SizedBox(height: 20),

                    // ================= Delivery Method =================
                    Titlecheckout(text: 'Choose Delivery Type'),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        InkWell(
                          onTap: () => controller.chooseDeliveryType("0"),
                          child: Carddeliverymethode(
                            isActive: controller.deliveryMethode == "0",
                            image: imageAsset.delivery,
                            text: 'Delivery',
                          ),
                        ),
                        SizedBox(width: 10),
                        InkWell(
                          onTap: () => controller.chooseDeliveryType("1"),
                          child: Carddeliverymethode(
                            isActive: controller.deliveryMethode == "1",
                            image: imageAsset.drivethrough,
                            text: 'Drive-through',
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 20),

                    // ================= Shipping Address =================
                    if (controller.deliveryMethode == '0')
                      Column(
                        children: [
                          Titlecheckout(text: 'Shipping Address'),
                          SizedBox(height: 20),
                          // Home Address - ID = 4
                          InkWell(
                            onTap: () => controller.chooseShippingAddress("4"),
                            child: Cardaddressmethode(
                              isActive: controller.addressId == "4",
                              title: 'Home',
                              subtitle: 'Damascus Street one building 23',
                            ),
                          ),
                          SizedBox(height: 10),
                          // Company Address - ID = 5
                          InkWell(
                            onTap: () => controller.chooseShippingAddress("5"),
                            child: Cardaddressmethode(
                              isActive: controller.addressId == "5",
                              title: 'Company',
                              subtitle: 'Damascus Street one building 23',
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
      ),
    );
  }
}
