import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerce_app/controller/favourite_controller.dart';
import 'package:e_commerce_app/core/constant/apilink.dart';
import 'package:e_commerce_app/core/constant/colors.dart';
import 'package:e_commerce_app/data/model/itemsmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomListItemsOffers extends StatelessWidget {
  const CustomListItemsOffers({
    super.key,
    required this.itemsmodel,
    this.onTap,
    this.onDetails,
  });
  final itemsModel itemsmodel;
  final void Function()? onTap;
  final void Function()? onDetails;
  @override
  Widget build(BuildContext context) {
    final String itemId =
        (itemsmodel.itemsId?.toString() ?? 'no-id-${itemsmodel.hashCode}');
    final String imageUrl =
        '${Applink.imageItems}/${itemsmodel.itemsImage ?? ''}';

    final int discount = (itemsmodel.itemsDiscount ?? 0);
    final String name = itemsmodel.itemsName ?? '';
    final String priceOld = (itemsmodel.itemsPrice ?? '').toString();
    final String priceNew =
        (itemsmodel.itemsPriceDiscount ?? itemsmodel.itemsPrice ?? '')
            .toString();

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {},
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x12000000),
              blurRadius: 14,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            // Image
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    width: 110,
                    height: 110,
                    fit: BoxFit.cover,
                    placeholder:
                        (context, url) => Container(
                          width: 110,
                          height: 110,
                          color: const Color(0xFFF3F4F6),
                          child: const Center(
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                    errorWidget:
                        (context, url, error) => Container(
                          width: 110,
                          height: 110,
                          color: const Color(0xFFF3F4F6),
                          child: const Icon(Icons.broken_image, size: 40),
                        ),
                  ),
                ),

                // Discount badge
                if (discount != 0)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: colorApp.red,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '-$discount%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(width: 12),

            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // title + fav
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: colorApp.black,
                          ),
                        ),
                      ),
                      GetBuilder<FavouriteControllerImp>(
                        builder: (controller) {
                          final isFav = controller.isFavourite[itemId] == "1";
                          return InkWell(
                            borderRadius: BorderRadius.circular(999),
                            onTap: () {
                              if (isFav) {
                                controller.setFavourite(itemId, "0");
                                controller.removeFav(itemId);
                              } else {
                                controller.setFavourite(itemId, "1");
                                controller.addFav(itemId);
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3F4F6),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Icon(
                                isFav
                                    ? Icons.favorite
                                    : Icons.favorite_outline_outlined,
                                color: colorApp.red,
                                size: 20,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  const SizedBox(height: 10),

                  // prices + button
                  Row(
                    children: [
                      Text(
                        '$priceNew \$',
                        style: TextStyle(
                          color: colorApp.red,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(width: 10),
                      if (discount != 0 && priceOld.isNotEmpty)
                        Text(
                          '$priceOld \$',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      const Spacer(),
                      SizedBox(
                        height: 34,
                        child: OutlinedButton(
                          onPressed: onDetails,
                          style: OutlinedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Details',
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
