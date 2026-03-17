import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edgardo_store_app/models/catergory_models.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../utils/constant/images.dart';
import '../../../utils/helper_function/helperFunction.dart';
import '../nav_screen/widgets/popular_item.dart';

class CategoryProductScreen extends StatelessWidget {
  const CategoryProductScreen({super.key, required this.catergoryModel});

  final CatergoryModels catergoryModel;

  @override
  Widget build(BuildContext context) {
    final Stream<QuerySnapshot> _productStream = FirebaseFirestore.instance
        .collection('products')
        .where('productCategory', isEqualTo: catergoryModel.categoryName)
        .snapshots();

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
                  ],
                ),
              ),

              Positioned(
                left: 61,
                top: 51,
                child: Text(
                  catergoryModel.categoryName,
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
        stream: _productStream,
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (snapshot.hasError) {
            return Text('Something went wrong');
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Text("Loading");
          }

          if (snapshot.data!.docs.isEmpty) {
            return Center(
              child: Text('No product under this \n check back later'),
            );
          }

          return GridView.builder(
            shrinkWrap: true,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
              childAspectRatio: 300 / 500,
            ),
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              final productData = snapshot.data!.docs[index];
              return PopularProductItemWidget(productData: productData);
            },
          );
        },
      ),
    );
  }
}
