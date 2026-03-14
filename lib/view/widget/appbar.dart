import 'package:flutter/material.dart';

// ignore: camel_case_types
class widgetAppBar extends StatelessWidget {
  final String text;
  final void Function()? onPressedSearch;
  final void Function()? onPressedNoti;
  final void Function()? onPressedFav;
  final void Function(String)? onChanged;
  final TextEditingController mycontroller;

  const widgetAppBar({
    super.key,
    required this.text,
    required this.onPressedSearch,
    required this.onPressedNoti,
    required this.onPressedFav,
    required this.onChanged,
    required this.mycontroller,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 75,
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              onChanged: onChanged,
              controller: mycontroller,
              decoration: InputDecoration(
                prefixIcon: IconButton(
                  onPressed: onPressedSearch,

                  icon: Icon(Icons.search, size: 30),
                ),
                hintText: text,
                fillColor: Colors.grey[200],
                filled: true,
                hintStyle: TextStyle(fontSize: 18),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(width: 10),
          Container(
            height: 60,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.grey[200],
            ),
            child: IconButton(
              onPressed: onPressedFav,
              icon: Icon(
                Icons.favorite_border_outlined,
                size: 30,
                color: Colors.grey[600],
              ),
            ),
          ),

          SizedBox(width: 10),
          Container(
            height: 60,
            width: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.grey[200],
            ),
            child: IconButton(
              onPressed: onPressedNoti,
              icon: Icon(
                Icons.notifications_active_outlined,
                size: 30,
                color: Colors.grey[600],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
