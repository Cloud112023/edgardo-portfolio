import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edgardo_store_app/controllers/banner_controller.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class VendorOrderDetailScreen extends StatefulWidget {
  const VendorOrderDetailScreen({super.key, required this.orderData});

  final QueryDocumentSnapshot<Object?> orderData;

  @override
  State<VendorOrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<VendorOrderDetailScreen> {
  double rating = 0;

  TextEditingController reviewController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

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
                      ElevatedButton(
                        onPressed: () async {
                          await FirebaseFirestore.instance
                              .collection('orders')
                              .doc(widget.orderData['orderID'])
                              .update({
                                'deliverd': true,
                                'processing': false,
                                'deliveredCount': FieldValue.increment(1),
                              });
                        },
                        child: widget.orderData['deliverd'] == true
                            ? Text('Delivered')
                            : Text('Mark as Delivered'),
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
