import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edgardo_store_app/controllers/banner_controller.dart';
import 'package:edgardo_store_app/provider/cart_provider.dart';
import 'package:edgardo_store_app/utils/helper_function/helperFunction.dart';
import 'package:edgardo_store_app/views/screens/inner_screens/shipping_address_screen.dart';
import 'package:edgardo_store_app/views/screens/main_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uuid/uuid.dart';

enum PaymentMethod {
  stripe,
  cashOnDelivery,
}

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  PaymentMethod? selectedPaymentMethod = PaymentMethod.stripe;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  bool _isLoading = false;

  String state = '';
  String city = '';
  String locality = '';

  void getUserData() {
    Stream<DocumentSnapshot> userDataStream = _firestore
        .collection('buyer')
        .doc(_auth.currentUser!.uid)
        .snapshots();

    userDataStream.listen((DocumentSnapshot userData) {
      if (userData.exists) {
        setState(() {
          state = userData.get('state');
          city = userData.get('city');
          locality = userData.get('locality');
        });
      }
    });
  }

  @override
  void initState() {
    getUserData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final cartItem = ref.watch(cartProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Checkout'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 10,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //address
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ShippingAddressScreen(),
                      ),
                    );
                  },
                  child: Container(
                    height: 100,
                    width: 350,
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 255, 255, 255),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: const Color.fromARGB(193, 142, 142, 142),
                          blurRadius: 10,
                          offset: Offset(0, 3),
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.location_on_outlined,
                              color: Colors.blue,
                              size: 30,
                            ),
                          ),

                          SizedBox(width: 15),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [Text('Add Address'), Text('Enter City')],
                          ),

                          Spacer(),
                          Icon(Icons.add_location_alt_sharp),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Your Item',
                style: GoogleFonts.lato(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: .7,
                ),
              ),

              ListView.builder(
                shrinkWrap: true,
                itemCount: cartItem.length,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final cartData = cartItem.values.toList()[index];
                  return Container(
                    height: KHelperFunction.getDeviceHeight(context) * .15,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: SizedBox(
                            width: 90,
                            height: double.infinity,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CachedNetworkImage(
                                imageUrl: BannerController.getImage(
                                  cartData.imageUrl[0],
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),

                        //Product Info
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  cartData.productName,
                                  style: GoogleFonts.lato(
                                    color: Colors.black,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: .7,
                                  ),
                                ),
                                Text(
                                  cartData.categoryName,
                                  style: GoogleFonts.lato(
                                    color: Colors.grey,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: .7,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '\$${cartData.productPrice.toStringAsFixed(2)}',
                              ),

                              Text(
                                '\+ ${cartData.quantity}',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: 10),
              Text(
                'Choose Payment method',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              RadioGroup<PaymentMethod>(
                groupValue: selectedPaymentMethod,
                onChanged: (value) {
                  setState(() {
                    selectedPaymentMethod = value!;
                  });
                },
                child: Column(
                  children: [
                    RadioListTile(
                      value: PaymentMethod.stripe,
                      title: Text('Stripe'),
                    ),

                    RadioListTile(
                      value: PaymentMethod.cashOnDelivery,
                      title: Text('Cash on Delivery'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomSheet: state == ''
          ? TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (ctx) => ShippingAddressScreen()),
                );
              },
              child: Text('Add Address'),
            )
          : Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 50,
                width: KHelperFunction.getDeviceWidth(context) * .9,
                child: ElevatedButton(
                  onPressed: () async {
                    if (selectedPaymentMethod == PaymentMethod.stripe) {
                      print('stripe');
                    } else {
                      setState(() {
                        _isLoading = true;
                      });
                      for (var item in cartItem.values) {
                        DocumentSnapshot userDoc = await _firestore
                            .collection('buyer')
                            .doc(_auth.currentUser!.uid)
                            .get();

                        CollectionReference orderRef = _firestore.collection(
                          'orders',
                        );

                        final orderID = Uuid().v4();
                        await orderRef.doc(orderID).set({
                          'orderID': orderID,
                          'productName': item.productName,
                          'productID': item.productID,
                          'size': item.productSize,
                          'quantity': item.quantity,
                          'price': item.quantity * item.productPrice,
                          'category': item.categoryName,
                          'productImage': item.imageUrl[0],
                          'state':
                              (userDoc.data() as Map<String, dynamic>)['state'],
                          'email':
                              (userDoc.data() as Map<String, dynamic>)['email'],
                          'locality':
                              (userDoc.data()
                                  as Map<String, dynamic>)['locality'],
                          'fullname':
                              (userDoc.data()
                                  as Map<String, dynamic>)['fullname'],
                          'buyerID':
                              (userDoc.data() as Map<String, dynamic>)['uid'],
                          'city':
                              (userDoc.data() as Map<String, dynamic>)['city'],
                          'deliveredCount': 0,
                          'deliverd': false,
                          'processing': true,
                          'vendorID': item.vendorID,
                        });
                      }

                      setState(() {
                        _isLoading = false;
                      });

                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Order have been placed!')),
                      );

                      ref.read(cartProvider.notifier).clearCartData();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return MainScreen();
                          },
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(5),
                    ),
                  ),
                  child: _isLoading
                      ? Center(
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          'Check out',
                          style: GoogleFonts.lato(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ),
    );
  }
}
