import 'dart:convert';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:edgardo_store_app/utils/helper_function/helperFunction.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';
import 'package:http/http.dart' as https;

class UploadProductScreen extends StatefulWidget {
  UploadProductScreen({super.key});

  @override
  State<UploadProductScreen> createState() => _UploadProductScreenState();
}

class _UploadProductScreenState extends State<UploadProductScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isEntered = false;
  bool _isLoading = false;
  final List<String> _categoryList = [];

  //upload to the cloudFirestore
  String? _selectedCategory;
  final List<String> _sizeList = [];
  TextEditingController _productNameController = TextEditingController();
  TextEditingController _productPriceController = TextEditingController();
  TextEditingController _productDiscountController = TextEditingController();
  TextEditingController _productDescriptionController = TextEditingController();
  TextEditingController _productQuantityController = TextEditingController();
  TextEditingController _sizeController = TextEditingController();

  final ImagePicker _picker = ImagePicker();

  final List<File> _images = [];

  void chooseImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile == null) {
      print('no image picked');
    } else {
      setState(() {
        _images.add(File(pickedFile.path));
      });
    }
  }

  //get categories from cloud firestore
  void getCategory() {
    _firestore.collection('categories').get().then((
      QuerySnapshot querySnapShot,
    ) {
      for (var doc in querySnapShot.docs) {
        setState(() {
          _categoryList.add(doc['categoryName']);
        });
      }
    });
  }

  Future<void> uploadImageToCloudinary() async {
    // upload image in cloudinary
    setState(() {
      _isLoading = true;
    });

    final List<String> _imageUrls = [];

    for (var image in _images) {
      final uri = Uri.parse(
        'https://api.cloudinary.com/v1_1/ddeocpu70/image/upload',
      );

      var request = https.MultipartRequest("POST", uri);

      request.fields['upload_preset'] = 'productPreset';
      request.fields['folder'] = 'products';

      final productID = Uuid().v4();
      request.files.add(
        await https.MultipartFile.fromPath(
          'file',
          image.path,
          filename: productID,
        ),
      );

      var response = await request.send();
      var responseData = await response.stream.bytesToString();
      var result = json.decode(responseData);

      if (response.statusCode == 200) {
        final String _imageUrl = result['secure_url'];
        _imageUrls.add(_imageUrl);
        print('images saved!');
      } else {
        print("Upload failed: ${result}");
        return null;
      }
    }
    await uploadToFireStore(_imageUrls);
    setState(() {
      _isLoading = false;
      clearAllControllers();
    });

    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Successfully uploaded Data')));
    }
  }

  Future<void> uploadToFireStore(List<String> urls) async {
    final productID = Uuid().v4();
    final vendorDoc = await FirebaseFirestore.instance
        .collection('vendors')
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .get();
    await _firestore.collection('products').doc(productID).set({
      'productID': productID,
      'productName': _productNameController.text,
      'productPrice': int.parse(_productPriceController.text),
      'productSizes': _sizeList,
      'productCategory': _selectedCategory,
      'description': _productDescriptionController.text,
      'discount': int.parse(_productDiscountController.text),
      'quantity': int.parse(_productQuantityController.text),
      'productImages': urls,
      'vendorID': FirebaseAuth.instance.currentUser!.uid,
      'vendorName': (vendorDoc.data() as Map<String, dynamic>)['fullname'],
      'rating': 0,
      'totalReview': 0,
      'isPopular': false,
    });
  }

  void clearAllControllers() {
    _productNameController.clear();
    _productPriceController.clear();
    _productDiscountController.clear();
    _productQuantityController.clear();
    _productDescriptionController.clear();
    _sizeController.clear();
    _images.clear();
    _sizeList.clear();
  }

  @override
  void initState() {
    getCategory();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          children: [
            GridView.builder(
              shrinkWrap: true,
              itemCount: _images.length + 1,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 4,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                return index == 0
                    ? Center(
                        child: IconButton(
                          onPressed: () {
                            chooseImage();
                          },
                          icon: Icon(Icons.add),
                        ),
                      )
                    : SizedBox(
                        child: Image.file(_images[index - 1]),
                      );
              },
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  TextFormField(
                    controller: _productNameController,
                    decoration: InputDecoration(
                      labelText: 'Enter product Name',
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter product';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),
            Row(
              children: [
                Flexible(
                  child: TextFormField(
                    controller: _productPriceController,
                    decoration: InputDecoration(
                      labelText: 'Enter Price',
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter price';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(width: 20),
                Flexible(child: createDropDownMenu()),
              ],
            ),

            SizedBox(height: 20),
            TextFormField(
              controller: _productDiscountController,
              decoration: InputDecoration(
                labelText: 'Discount Price',
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter discount';
                }
                return null;
              },
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: _productQuantityController,
              decoration: InputDecoration(
                labelText: 'Quantity',
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter discount';
                }
                return null;
              },
            ),

            SizedBox(height: 20),
            TextFormField(
              controller: _productDescriptionController,
              maxLength: 800,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: 'Description',
                filled: true,
                fillColor: Colors.grey.shade200,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter description';
                }
                return null;
              },
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Flexible(
                  child: SizedBox(
                    width: 200,
                    child: TextFormField(
                      controller: _sizeController,
                      decoration: InputDecoration(
                        labelText: 'Add Size',
                        filled: true,
                        fillColor: Colors.grey.shade200,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          _isEntered = true;
                        });
                      },
                    ),
                  ),
                ),
                SizedBox(width: 10),
                _isEntered
                    ? Flexible(
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _sizeList.add(_sizeController.text);
                              _sizeController.clear();
                            });
                          },
                          child: Text(' Add'),
                        ),
                      )
                    : Text(''),
              ],
            ),
            _sizeList.isNotEmpty
                ? Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: 50,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _sizeList.length,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              setState(() {
                                _sizeList.removeAt(index);
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(
                                    8,
                                  ),
                                  color: Colors.blue.shade800,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    _sizeList[index],
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  )
                : Text(''),

            SizedBox(
              width: KHelperFunction.getDeviceWidth(context) * .9,
              height: 40,
              child: ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    await uploadImageToCloudinary();
                  } else {
                    print('invalid product input');
                  }
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black,
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(8),
                  ),
                ),
                child: _isLoading
                    ? Center(child: CircularProgressIndicator())
                    : Text(
                        'Upload Product',
                        style: TextStyle(color: Colors.white),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget createDropDownMenu() {
    return DropdownButtonFormField<String>(
      initialValue: _categoryList.isEmpty
          ? 'No Category'
          : _categoryList[0].toString(),
      decoration: InputDecoration(
        labelText: 'Select Category',
        filled: true,
        fillColor: Colors.grey.shade200,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
      items: _categoryList.map((value) {
        return DropdownMenuItem(
          value: value,
          child: Text(value),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() {
            _selectedCategory = value;
          });
        }
      },
    );
  }
}
