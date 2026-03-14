import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';
import 'package:flutter/material.dart';

class Customcard extends StatelessWidget {
  const Customcard({
    super.key,
    required this.name,
    required this.price,
    required this.count,
    required this.onAdd,
    required this.onRemove,
    required this.image,
  });
  final String name;
  final String price;
  final String count;
  final void Function()? onAdd;
  final void Function()? onRemove;
  final String image;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Card(
        child: Row(
          children: [
            CachedNetworkImage(imageUrl: '${Applink.imageItems}/$image'),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "\$ $price",
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove, color: Colors.grey),
                  onPressed: onRemove,
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    count,
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.grey),
                  onPressed: onAdd,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
