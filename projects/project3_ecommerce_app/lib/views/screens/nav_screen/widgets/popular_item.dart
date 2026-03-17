import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../../../controllers/banner_controller.dart';
import '../../inner_screens/product_detail_screen.dart';

class PopularProductItemWidget extends StatelessWidget {
  const PopularProductItemWidget({
    super.key,
    required this.productData,
  });

  final QueryDocumentSnapshot<Object?> productData;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (ctx) => ProductDetailScreen(product: productData),
          ),
        );
      },
      child: SizedBox(
        width: 110,
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: 87,
                height: 81,
                decoration: BoxDecoration(
                  color: Color(0xFFB0CCFF),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: CachedNetworkImage(
                  imageUrl: BannerController.getImage(
                    productData['productImages'][0],
                  ),
                ),
              ),
            ),
            SizedBox(height: 8),
            Text('\$${productData['discount']}'),
            Text(
              productData['productName'],
              style: TextStyle(
                fontFamily: 'lato',
                color: Colors.black,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
