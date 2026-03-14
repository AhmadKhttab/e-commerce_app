import 'package:e_commerce_app/controller/cart_controller.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/view/widget/cart/custombuttoncuppon.dart';
import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';

class Custombottomnavbar extends StatelessWidget {
  const Custombottomnavbar({
    super.key,
    required this.price,
    required this.discount,
    required this.totalprice,
    required this.cupponcontroller,
    required this.onApplyCuppon,
  });
  final String price;
  final String discount;
  final String totalprice;
  final TextEditingController cupponcontroller;
  final void Function()? onApplyCuppon;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GetBuilder<CartControllerImp>(
          builder:
              (controller) =>
                  controller.cupponname == null
                      ? Container(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 2,
                              child: TextFormField(
                                controller: cupponcontroller,
                                decoration: InputDecoration(
                                  hintText: 'Cuppon Code',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Custombuttoncuppon(
                                onPressed: onApplyCuppon,
                                text: 'apply',
                              ),
                            ),
                          ],
                        ),
                      )
                      : Text(
                        "Cuppon Code of ${controller.cupponname}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: colorApp.primary,
                        ),
                      ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("Price", style: TextStyle(fontSize: 16)),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("$price \$", style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("discount", style: TextStyle(fontSize: 16)),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("$discount ", style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
        SizedBox(height: 5),
        Divider(),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Total Price",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: colorApp.red,
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text("$totalprice \$", style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
        SizedBox(height: 20),
        GetBuilder<CartControllerImp>(
          builder:
              (controller) => Container(
                margin: EdgeInsets.symmetric(horizontal: 20),

                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    controller.goToCheckout();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorApp.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "ORDER",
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
