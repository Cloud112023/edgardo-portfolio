import 'package:edgardo_store_app/utils/constant/images.dart';
import 'package:edgardo_store_app/utils/helper_function/helperFunction.dart';
import 'package:edgardo_store_app/views/screens/nav_screen/widgets/vendors_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StoresScreen extends StatelessWidget {
  const StoresScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                left: 61,
                top: 51,
                child: Text(
                  'Stores',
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
      body: VendorsWidget(),
    );
  }
}
