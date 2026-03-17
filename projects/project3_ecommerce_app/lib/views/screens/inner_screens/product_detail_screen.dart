import 'package:cached_network_image/cached_network_image.dart';
import 'package:edgardo_store_app/controllers/banner_controller.dart';
import 'package:edgardo_store_app/provider/favorite_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:edgardo_store_app/provider/cart_provider.dart';

class ProductDetailScreen extends ConsumerWidget {
  const ProductDetailScreen({super.key, required this.product});

  final dynamic product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteData = ref.watch(favoriteProvider);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              product['productName'],
              style: GoogleFonts.lato(
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),

            IconButton(
              onPressed: () {
                ref
                    .read(favoriteProvider.notifier)
                    .addProductToFavorite(
                      productName: product['productName'],
                      productID: product['productID'],
                      imageurls: product['productImages'],
                      productPrice: product['productPrice'],
                    );
              },
              icon: favoriteData.containsKey(product['productID'])
                  ? Icon(
                      Icons.favorite,
                      color: Colors.red,
                    )
                  : Icon(
                      Icons.favorite_border,
                      color: Colors.red,
                    ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 260,
                height: 274,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 255, 255),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 5,
                      top: 25,
                      child: Container(
                        width: 250,
                        height: 220,
                        clipBehavior: Clip.hardEdge,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 174, 70, 238),
                          borderRadius: BorderRadius.circular(200),
                        ),
                      ),
                    ),

                    Positioned(
                      left: 30,
                      top: 10,
                      child: Container(
                        width: 200,
                        height: 250,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 187, 134, 245),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: PageView.builder(
                          itemCount: product['productImages'].length,
                          itemBuilder: (context, index) {
                            final String productImage =
                                product['productImages'][index];
                            return Padding(
                              padding: const EdgeInsets.all(15),
                              child: CachedNetworkImage(
                                width: 50,
                                height: 50,
                                imageUrl: BannerController.getImage(
                                  productImage,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    product['productName'],
                    style: GoogleFonts.roboto(
                      fontSize: 17,
                      color: const Color.fromARGB(255, 174, 70, 238),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    '\$${product['productPrice'].toStringAsFixed(2)}',
                    style: GoogleFonts.roboto(
                      fontSize: 17,
                      color: const Color.fromARGB(255, 174, 70, 238),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                product['productCategory'],
                style: GoogleFonts.roboto(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),

            product['rating'] == 0
                ? Text('')
                : Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.star,
                          color: Colors.amber,
                        ),
                        SizedBox(width: 10),
                        Text(
                          product['rating'].toStringAsFixed(1),
                          style: GoogleFonts.roboto(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          '(${product['totalReview']})',
                          style: GoogleFonts.roboto(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Sizes:',
                    style: GoogleFonts.lato(
                      color: const Color.fromARGB(255, 114, 114, 114),
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(
                    height: 60,
                    child: ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemCount: product['productSizes'].length,
                      itemBuilder: (context, index) {
                        final String size = product['productSizes'][index];
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: InkWell(
                            onTap: () {},
                            child: Container(
                              decoration: BoxDecoration(
                                color: Color.fromARGB(255, 47, 24, 255),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  size,
                                  style: GoogleFonts.lato(
                                    color: Color.fromARGB(255, 255, 255, 255),
                                    fontSize: 17,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About',
                    style: GoogleFonts.lato(
                      color: Colors.black,
                      fontSize: 17,
                      letterSpacing: 1,
                    ),
                  ),
                  Text(product['description']),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomSheet: SizedBox(
        width: 386,
        child: ElevatedButton(
          onPressed: () {
            ref
                .read(cartProvider.notifier)
                .addProductsToCart(
                  productName: product['productName'],
                  productPrice: product['productPrice'],
                  categoryName: product['productCategory'],
                  imageUrl: product['productImages'],
                  quantity: 1,
                  instock: product['quantity'],
                  productID: product['productID'],
                  productSize: '',
                  discount: product['discount'],
                  description: product['description'],
                  vendorID: product['vendorID'],
                );

            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(product['productName'])));
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 174, 70, 238),
          ),
          child: Text(
            'Add to Cart',
            style: GoogleFonts.lato(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
        ),
      ),
    );
  }
}
