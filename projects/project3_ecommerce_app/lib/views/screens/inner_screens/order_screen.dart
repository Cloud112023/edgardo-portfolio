import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edgardo_store_app/controllers/banner_controller.dart';
import 'package:edgardo_store_app/utils/helper_function/helperFunction.dart';
import 'package:edgardo_store_app/views/screens/inner_screens/order_detail_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../utils/constant/images.dart';

class OrderScreen extends StatelessWidget {
  OrderScreen({super.key});

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  //Get all the current user orders.
  final Stream<QuerySnapshot> _usersStream = FirebaseFirestore.instance
      .collection('orders')
      .where('buyerID', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
      .snapshots();

  @override
  Widget build(BuildContext context) {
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

                    // Positioned(
                    //   top: 0,
                    //   right: 0,
                    //   child: Badge(
                    //     badgeStyle: BadgeStyle(
                    //       badgeColor: Colors.yellow.shade800,
                    //     ),
                    //     badgeContent: Text(
                    //       cartData.length.toString(),
                    //       style: GoogleFonts.lato(
                    //         color: Colors.white,
                    //         fontWeight: FontWeight.bold,
                    //       ),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),

              Positioned(
                left: 61,
                top: 51,
                child: Text(
                  'My Order',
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
      body: StreamBuilder<QuerySnapshot>(
        stream: _usersStream,
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasError) {
            return Text('Something went wrong');
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.data!.docs.isEmpty) {
            return Center(child: Text('No Orders'));
          }

          return Center(
            child: SizedBox(
              width: 350,
              child: ListView.builder(
                itemCount: snapshot.data!.docs.length,
                itemBuilder: (context, index) {
                  final orderData = snapshot.data!.docs[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 20,
                    ),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (ctx) =>
                                OrderDetailScreen(orderData: orderData),
                          ),
                        );
                      },
                      child: Container(
                        height: 150,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: const Color.fromARGB(255, 255, 255, 255),
                          border: Border.all(
                            color: const Color.fromARGB(255, 179, 179, 179),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 24),
                                  child: Container(
                                    height: 90,
                                    width: 90,
                                    clipBehavior: Clip.hardEdge,
                                    decoration: BoxDecoration(
                                      color: Colors.green,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: CachedNetworkImage(
                                        imageUrl: BannerController.getImage(
                                          orderData['productImage'],
                                        ),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      orderData['productName'],
                                    ),
                                    Text(orderData['category']),
                                  ],
                                ),
                                Spacer(),

                                Padding(
                                  padding: const EdgeInsets.only(right: 24),
                                  child: Text(
                                    '\$${orderData['price'].toStringAsFixed(2)}',
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(left: 24),
                                  child: Container(
                                    height: 30,
                                    width: 90,
                                    decoration: BoxDecoration(
                                      color: orderData['deliverd'] == true
                                          ? Colors.blue
                                          : orderData['processing'] == true
                                          ? Colors.amber
                                          : Colors.red,
                                    ),
                                    child: Center(
                                      child: Text(
                                        orderData['deliverd'] == true
                                            ? 'Delivered'
                                            : orderData['processing'] == true
                                            ? 'Processing'
                                            : 'Cancelled',
                                      ),
                                    ),
                                  ),
                                ),

                                Padding(
                                  padding: const EdgeInsets.only(right: 24),
                                  child: InkWell(
                                    onTap: () async {
                                      await _firestore
                                          .collection('orders')
                                          .doc(orderData['orderID'])
                                          .delete();
                                    },
                                    child: Icon(Icons.delete_forever_rounded),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
