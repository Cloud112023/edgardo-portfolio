import 'package:edgardo_store_app/views/screens/nav_screen/widgets/banner_widget.dart';
import 'package:edgardo_store_app/views/screens/nav_screen/widgets/category_item.dart';
import 'package:edgardo_store_app/views/screens/nav_screen/widgets/header_widget.dart';
import 'package:edgardo_store_app/views/screens/nav_screen/widgets/popular_item.dart';
import 'package:edgardo_store_app/views/screens/nav_screen/widgets/popular_product_widget.dart';

import 'package:edgardo_store_app/views/screens/nav_screen/widgets/recommended_product_widget.dart';
import 'package:edgardo_store_app/views/screens/nav_screen/widgets/resuable_text_widget.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            HeaderWidget(),
            BannerWidget(),
            CategoryItem(),
            ResuableTextWidget(
              title: 'Recommended For you',
              subtitle: 'View All',
            ),
            RecommendedProductWidget(),
            ResuableTextWidget(
              title: 'Popular product',
              subtitle: 'View All',
            ),
            PopularProductWidget(),
          ],
        ),
      ),
    );
  }
}
