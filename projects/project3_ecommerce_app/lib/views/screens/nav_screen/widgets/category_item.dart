import 'package:cached_network_image/cached_network_image.dart';
import 'package:edgardo_store_app/controllers/banner_controller.dart';
import 'package:edgardo_store_app/controllers/category_controller.dart';
import 'package:edgardo_store_app/views/screens/inner_screens/category_product_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CategoryItem extends StatefulWidget {
  const CategoryItem({super.key});

  @override
  State<CategoryItem> createState() => _CategoryItemState();
}

class _CategoryItemState extends State<CategoryItem> {
  @override
  Widget build(BuildContext context) {
    final CategoryController categoryController =
        Get.find<CategoryController>();

    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: categoryController.categories.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (ctx) => CategoryProductScreen(
                        catergoryModel: categoryController.categories[index],
                      ),
                    ),
                  );
                },
                child: Column(
                  children: [
                    CachedNetworkImage(
                      height: 50,
                      width: 50,
                      imageUrl: BannerController.getImage(
                        categoryController.categories[index].categoryImage,
                      ),
                      fit: BoxFit.cover,
                      progressIndicatorBuilder:
                          (context, url, downloadProgress) => Center(
                            child: CircularProgressIndicator(
                              value: downloadProgress.progress,
                            ),
                          ),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
                    Text(categoryController.categories[index].categoryName),
                  ],
                ),
              );
            },
          ),
        ],
      );
    });
  }
}
