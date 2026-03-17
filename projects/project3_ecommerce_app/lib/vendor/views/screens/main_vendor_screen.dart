import 'package:edgardo_store_app/vendor/views/screens/bottomNavigationBar/earnings_screen.dart';
import 'package:edgardo_store_app/vendor/views/screens/bottomNavigationBar/edit_product_screen.dart';
import 'package:edgardo_store_app/vendor/views/screens/bottomNavigationBar/upload_product_screen.dart';
import 'package:edgardo_store_app/vendor/views/screens/bottomNavigationBar/vendor_order_screen.dart';
import 'package:edgardo_store_app/vendor/views/screens/bottomNavigationBar/vendor_profile_screen.dart';
import 'package:flutter/material.dart';

class MainVendorScreen extends StatefulWidget {
  const MainVendorScreen({super.key});

  @override
  State<MainVendorScreen> createState() => _MainVendorScreenState();
}

class _MainVendorScreenState extends State<MainVendorScreen> {
  int pageIndex = 0;

  final List<Widget> _pages = [
    EarningsScreen(),
    UploadProductScreen(),
    VendorOrderScreen(),
    EditProductScreen(),
    VendorProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        currentIndex: pageIndex,
        onTap: (value) {
          setState(() {
            pageIndex = value;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.money), label: 'Earning'),
          BottomNavigationBarItem(
            icon: Icon(Icons.upload_file_outlined),
            label: 'Upload',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Orders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.edit_document),
            label: 'Edit',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
      body: _pages[pageIndex],
    );
  }
}
