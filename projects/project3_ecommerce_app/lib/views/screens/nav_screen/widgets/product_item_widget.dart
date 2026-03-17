import 'package:cached_network_image/cached_network_image.dart';
import 'package:edgardo_store_app/controllers/banner_controller.dart';
import 'package:edgardo_store_app/views/screens/inner_screens/product_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductItemWidget extends StatelessWidget {
  const ProductItemWidget({super.key, required this.product});

  final dynamic product;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (ctx) => ProductDetailScreen(product: product),
          ),
        );
      },
      child: SizedBox(
        height: 145,
        width: 245,
        child: Card(
          color: const Color.fromARGB(255, 255, 255, 255),
          elevation: 10,
          shadowColor: Colors.black,
          child: Stack(
            children: [
              Positioned(
                left: 10,
                bottom: 100,
                child: Text(
                  product['productName'],
                  style: GoogleFonts.lato(
                    color: const Color.fromARGB(255, 14, 14, 14),
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.3,
                  ),
                ),
              ),

              Positioned(
                left: 30,
                bottom: 70,
                child: Text(
                  product['rating'] == 0
                      ? ''
                      : product['rating'].toStringAsFixed(1),
                  style: GoogleFonts.lato(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              product['rating'] == 0
                  ? SizedBox()
                  : Positioned(
                      left: 8,
                      bottom: 72,
                      child: Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 18,
                      ),
                    ),
              Positioned(
                left: 80,
                bottom: 70,
                child: Text(
                  '500>Sold',
                  style: GoogleFonts.lato(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Positioned(
                left: 10,
                bottom: 40,
                child: Text(
                  product['productCategory'],
                  style: GoogleFonts.lato(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Positioned(
                left: 10,
                bottom: 10,
                child: Text(
                  '\$${product['discount'].toString()}',
                  style: GoogleFonts.lato(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Positioned(
                left: 100,
                bottom: 10,
                child: Text(
                  '\$${product['productPrice'].toString()}',
                  style: GoogleFonts.lato(
                    color: Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ),
              Positioned(
                left: 10,
                child: Container(
                  height: 110,
                  width: 210,
                  decoration: BoxDecoration(color: Colors.amber.shade100),
                ),
              ),

              Positioned(
                top: 5,
                left: 70,
                child: Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 255, 191, 0),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CachedNetworkImage(
                      imageUrl: BannerController.getImage(
                        product['productImages'][0],
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 7,
                right: 25,
                child: Container(
                  height: 30,
                  width: 30,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 226, 98, 18),
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Icon(
                    Icons.favorite_border,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
