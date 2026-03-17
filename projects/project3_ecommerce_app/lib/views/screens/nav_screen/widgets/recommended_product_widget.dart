import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edgardo_store_app/views/screens/nav_screen/widgets/product_item_widget.dart';
import 'package:flutter/material.dart';

class RecommendedProductWidget extends StatefulWidget {
  const RecommendedProductWidget({super.key});

  @override
  State<RecommendedProductWidget> createState() =>
      _RecommendedProductWidgetState();
}

class _RecommendedProductWidgetState extends State<RecommendedProductWidget> {
  @override
  Widget build(BuildContext context) {
    final Stream<QuerySnapshot> _productStream = FirebaseFirestore.instance
        .collection('products')
        .snapshots();
    return StreamBuilder<QuerySnapshot>(
      stream: _productStream,
      builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
        if (snapshot.hasError) {
          return Text('Something went wrong');
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text("Loading");
        }

        return SizedBox(
          height: 250,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              final data = snapshot.data!.docs[index];
              return ProductItemWidget(product: data);
            },
          ),
        );
      },
    );
  }
}
