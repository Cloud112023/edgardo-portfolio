import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edgardo_store_app/controllers/banner_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderDetailScreen extends StatefulWidget {
  const OrderDetailScreen({super.key, required this.orderData});

  final QueryDocumentSnapshot<Object?> orderData;

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  double rating = 0;

  TextEditingController reviewController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future<bool> hasUserReviewedProduct(String productID) async {
    final user = FirebaseAuth.instance.currentUser;
    final querySnapshot = await FirebaseFirestore.instance
        .collection('productReview')
        .where('productID', isEqualTo: productID)
        .where('buyerID', isEqualTo: user!.uid)
        .get();

    return querySnapshot.docs.isNotEmpty;
  }

  void updateProductRating(String productID) async {
    final querySnapshot = await FirebaseFirestore.instance
        .collection('productReview')
        .where('productID', isEqualTo: productID)
        .get();

    double totalRating = 0;
    int totalReview = querySnapshot.docs.length;
    for (var doc in querySnapshot.docs) {
      totalRating += doc['rating'];
    }

    final double averageRating = totalReview > 0
        ? totalRating / totalReview
        : 0;

    await FirebaseFirestore.instance
        .collection('products')
        .doc(productID)
        .update({
          'rating': averageRating,
          'totalReview': totalReview,
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.orderData['productName']),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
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
                                widget.orderData['productImage'],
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
                            widget.orderData['productName'],
                          ),
                          Text(widget.orderData['category']),
                        ],
                      ),
                      Spacer(),

                      Padding(
                        padding: const EdgeInsets.only(right: 24),
                        child: Text(
                          '\$${widget.orderData['price'].toStringAsFixed(2)}',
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
                            color: widget.orderData['deliverd'] == true
                                ? Colors.blue
                                : widget.orderData['processing'] == true
                                ? Colors.amber
                                : Colors.red,
                          ),
                          child: Center(
                            child: Text(
                              widget.orderData['deliverd'] == true
                                  ? 'Delivered'
                                  : widget.orderData['processing'] == true
                                  ? 'Processing'
                                  : 'Cancelled',
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 20,
                horizontal: 10,
              ),
              child: Container(
                width: 300,
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 255, 255),
                  border: Border.all(color: Colors.grey),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          'Delivery address',
                          style: GoogleFonts.lato(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        widget.orderData['state'] +
                            ", " +
                            widget.orderData['city'],
                      ),
                      Text(widget.orderData['locality']),
                      SizedBox(height: 10),
                      Text(
                        'To: ${widget.orderData['fullname']}',
                        style: GoogleFonts.lato(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      Center(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: widget.orderData['deliverd']
                              ? ElevatedButton(
                                  onPressed: () async {
                                    final productID =
                                        widget.orderData['productID'];

                                    final hasReviewed =
                                        await hasUserReviewedProduct(productID);
                                    if (!context.mounted) return;
                                    if (hasReviewed) {
                                      showDialog(
                                        context: context,
                                        builder: (ctx) {
                                          return Form(
                                            key: _formKey,
                                            child: AlertDialog(
                                              title: Text('Update a Review'),
                                              content: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  TextFormField(
                                                    controller:
                                                        reviewController,
                                                    decoration: InputDecoration(
                                                      labelText: 'Your Review',
                                                    ),
                                                    validator: (value) {
                                                      if (value!.isEmpty) {
                                                        return 'Please Input Review';
                                                      }
                                                      return null;
                                                    },
                                                  ),
                                                  RatingBar.builder(
                                                    direction: Axis.horizontal,
                                                    minRating: 1,
                                                    maxRating: 5,
                                                    allowHalfRating: true,
                                                    itemSize: 24,
                                                    unratedColor: Colors.grey,
                                                    itemCount: 5,
                                                    itemPadding:
                                                        EdgeInsetsGeometry.symmetric(
                                                          horizontal: 4,
                                                        ),
                                                    itemBuilder: (context, _) {
                                                      return Icon(
                                                        Icons.star,
                                                        color: Colors.amber,
                                                      );
                                                    },
                                                    onRatingUpdate: (value) {
                                                      rating = value;
                                                    },
                                                  ),
                                                ],
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () async {
                                                    if (_formKey.currentState!
                                                        .validate()) {
                                                      await FirebaseFirestore
                                                          .instance
                                                          .collection(
                                                            'productReview',
                                                          )
                                                          .doc(
                                                            widget
                                                                .orderData['productID'],
                                                          )
                                                          .update({
                                                            'reviewID': widget
                                                                .orderData['productID'],
                                                            'productID': widget
                                                                .orderData['productID'],
                                                            'fullname': widget
                                                                .orderData['fullname'],
                                                            'email': widget
                                                                .orderData['email'],
                                                            'buyerID':
                                                                FirebaseAuth
                                                                    .instance
                                                                    .currentUser!
                                                                    .uid,
                                                            'rating': rating,
                                                            'review':
                                                                reviewController
                                                                    .text,
                                                            'timeStamp':
                                                                Timestamp.now(),
                                                          });
                                                      if (context.mounted) {
                                                        Navigator.pop(context);
                                                        reviewController
                                                            .clear();
                                                        rating = 0;

                                                        updateProductRating(
                                                          productID,
                                                        );
                                                      }
                                                    }
                                                  },
                                                  child: Text('Submit'),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    } else {
                                      showDialog(
                                        context: context,
                                        builder: (ctx) {
                                          return Form(
                                            key: _formKey,
                                            child: AlertDialog(
                                              title: Text('Leave a Review'),
                                              content: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  TextFormField(
                                                    controller:
                                                        reviewController,
                                                    decoration: InputDecoration(
                                                      labelText: 'Your Review',
                                                    ),
                                                    validator: (value) {
                                                      if (value!.isEmpty) {
                                                        return 'Please Input Review';
                                                      }
                                                      return null;
                                                    },
                                                  ),
                                                  RatingBar.builder(
                                                    direction: Axis.horizontal,
                                                    minRating: 1,
                                                    maxRating: 5,
                                                    allowHalfRating: true,
                                                    itemSize: 24,
                                                    unratedColor: Colors.grey,
                                                    itemCount: 5,
                                                    itemPadding:
                                                        EdgeInsetsGeometry.symmetric(
                                                          horizontal: 4,
                                                        ),
                                                    itemBuilder: (context, _) {
                                                      return Icon(
                                                        Icons.star,
                                                        color: Colors.amber,
                                                      );
                                                    },
                                                    onRatingUpdate: (value) {
                                                      rating = value;
                                                    },
                                                  ),
                                                ],
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () async {
                                                    if (_formKey.currentState!
                                                        .validate()) {
                                                      await FirebaseFirestore
                                                          .instance
                                                          .collection(
                                                            'productReview',
                                                          )
                                                          .doc(
                                                            widget
                                                                .orderData['productID'],
                                                          )
                                                          .set({
                                                            'reviewID': widget
                                                                .orderData['productID'],
                                                            'productID': widget
                                                                .orderData['productID'],
                                                            'fullname': widget
                                                                .orderData['fullname'],
                                                            'email': widget
                                                                .orderData['email'],
                                                            'buyerID':
                                                                FirebaseAuth
                                                                    .instance
                                                                    .currentUser!
                                                                    .uid,
                                                            'rating': rating,
                                                            'review':
                                                                reviewController
                                                                    .text,
                                                            'timeStamp':
                                                                Timestamp.now(),
                                                          });
                                                      if (context.mounted) {
                                                        Navigator.pop(context);
                                                        reviewController
                                                            .clear();
                                                        rating = 0;
                                                        updateProductRating(
                                                          productID,
                                                        );
                                                      }
                                                    }
                                                  },
                                                  child: Text('Submit'),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      );
                                    }
                                  },
                                  child: Text('Rate item'),
                                )
                              : Text(''),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
