import 'package:badges/badges.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:edgardo_store_app/controllers/banner_controller.dart';
import 'package:edgardo_store_app/provider/favorite_provider.dart';
import 'package:edgardo_store_app/utils/helper_function/helperFunction.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../utils/constant/images.dart';
import '../main_screen.dart';

class FavoriteScreen extends ConsumerWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wishItem = ref.watch(favoriteProvider);
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(
          KHelperFunction.getDeviceHeight(context) * .20,
        ),
        child: Container(
          width: KHelperFunction.getDeviceWidth(context),
          height: 118,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(kImages.cartb),
              fit: BoxFit.cover,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 322,
                top: 52,
                child: Stack(
                  children: [
                    Image.asset(
                      kImages.not,
                      width: 26,
                      height: 26,
                    ),

                    Positioned(
                      top: 0,
                      right: 0,
                      child: Badge(
                        badgeStyle: BadgeStyle(
                          badgeColor: Colors.yellow.shade800,
                        ),
                        badgeContent: Text(
                          wishItem.length.toString(),
                          style: GoogleFonts.lato(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                left: 61,
                top: 51,
                child: Text(
                  'My Favorite',
                  style: GoogleFonts.lato(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: wishItem.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Your wishlist is empty \n you can add wishlist from button below',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.roboto(fontSize: 17, letterSpacing: 1.7),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MainScreen(),
                        ),
                      );
                    },
                    child: Text(
                      'Add now',
                      style: GoogleFonts.roboto(
                        fontSize: 17,
                        letterSpacing: 1.7,
                      ),
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: wishItem.length,
              itemBuilder: (context, index) {
                final wishData = wishItem.values.toList()[index];
                return Padding(
                  padding: const EdgeInsets.all(10),
                  child: Align(
                    alignment: Alignment.center,
                    child: Container(
                      height: KHelperFunction.getDeviceHeight(context) * .15,
                      width: KHelperFunction.getDeviceWidth(context) * .9,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: const Color.fromARGB(255, 111, 110, 110),
                            spreadRadius: 2,
                            blurRadius: 10,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            left: 50,
                            top: 18,
                            child: Container(
                              color: Colors.red,
                              height:
                                  KHelperFunction.getDeviceHeight(context) *
                                  .11,
                              width:
                                  KHelperFunction.getDeviceWidth(context) * .25,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: CachedNetworkImage(
                                  imageUrl: BannerController.getImage(
                                    wishData.imageurls[0],
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Positioned(
                            left: 170,
                            top: 20,
                            child: Text(
                              wishData.productName,
                              style: GoogleFonts.lato(
                                color: const Color.fromARGB(255, 28, 28, 28),
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1,
                              ),
                            ),
                          ),

                          Positioned(
                            right: 30,
                            top: 25,
                            child: Text(
                              '\$${wishData.productPrice.toStringAsFixed(2)}',
                            ),
                          ),

                          Positioned(
                            top: 63,
                            right: 30,
                            child: IconButton(
                              onPressed: () {
                                ref
                                    .read(favoriteProvider.notifier)
                                    .removeItem(wishData.productID);
                              },
                              icon: Icon(Icons.delete_forever),
                              iconSize: 50,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
