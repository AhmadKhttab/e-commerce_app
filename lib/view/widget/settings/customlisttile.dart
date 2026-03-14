import 'package:flutter/material.dart';

class Customlisttile extends StatelessWidget {
  const Customlisttile({
    super.key,
    required this.text,
    required this.leadingicon,
    required this.colorIcon,
    required this.onTap,
  });
  final IconData leadingicon;
  final String text;
  final Color colorIcon;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(leadingicon, color: colorIcon),
      title: Text(text, style: TextStyle(color: colorIcon)),
      trailing: Icon(Icons.arrow_forward_ios, size: 16, color: colorIcon),
      onTap: onTap,
    );
  }
}
