import 'package:edgardo_store_app/utils/constant/images.dart';
import 'package:edgardo_store_app/utils/helper_function/helperFunction.dart';
import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {
  const HeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: KHelperFunction.getDeviceWidth(context),
      height: KHelperFunction.getDeviceHeight(context) * .14,
      child: Stack(
        children: [
          Image.asset(
            kImages.searchBanner,
            width: KHelperFunction.getDeviceWidth(context),
            fit: BoxFit.cover,
          ),
          Positioned(
            bottom: 10,
            left: 48,
            child: SizedBox(
              height: 50,
              width: 250,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Enter Text',
                  hintStyle: TextStyle(fontSize: 14, color: Color(0xFF7F7F7F)),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 16,
                  ),
                  prefixIcon: Image.asset(kImages.searc1),
                  suffixIcon: Image.asset(kImages.cam),
                  fillColor: Colors.grey.shade200,
                  filled: true,
                  focusColor: Colors.black,
                ),
              ),
            ),
          ),

          Positioned(
            left: 311,
            top: 78,
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: () {},
                child: Ink(
                  width: 31,
                  height: 31,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage(kImages.bell)),
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            left: 354,
            top: 78,
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: () {},
                child: Ink(
                  width: 31,
                  height: 31,
                  decoration: BoxDecoration(
                    image: DecorationImage(image: AssetImage(kImages.message)),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
