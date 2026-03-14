import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:flutter/widgets.dart';

class customAppcart extends StatelessWidget {
  const customAppcart({super.key, required this.itemscount});
  final String itemscount;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: double.infinity,
      height: 30,
      padding: EdgeInsets.only(bottom: 5),
      margin: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: colorApp.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        "You have $itemscount items in your cart",
        textAlign: TextAlign.center,
      ),
    );
  }
}
