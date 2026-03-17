import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edgardo_store_app/models/catergory_models.dart';
import 'package:get/state_manager.dart';

class CategoryController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _fetchCategories();
  }

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final RxList<CatergoryModels> categories = <CatergoryModels>[].obs;

  void _fetchCategories() {
    _firestore.collection('categories').snapshots().listen((
      querySnopshat,
    ) {
      categories.assignAll(
        querySnopshat.docs.map((doc) {
          final data = doc.data();

          return CatergoryModels(
            categoryName: data['categoryName'],
            categoryImage: data['categoryImage'],
          );
        }).toList(),
      );
    });
  }
}
