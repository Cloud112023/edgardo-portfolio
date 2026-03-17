import 'package:edgardo_store_app/controllers/category_controller.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import 'views/screens/authentication_screen/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Platform.isAndroid
      ? await Firebase.initializeApp(
          options: FirebaseOptions(
            apiKey: 'AIzaSyDikbocXvorOsonwYKjPIiWBthhLn75S08',
            appId: '1:830479264490:android:41f8f5f1c760670f5bc593',
            messagingSenderId: '830479264490',
            projectId: 'store-app-573fd',
          ),
        )
      : await Firebase.initializeApp();
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );
    return GetMaterialApp(
      home: LoginScreen(),
      initialBinding: BindingsBuilder(() {
        Get.lazyPut<CategoryController>(() => CategoryController());
      }),
    );
  }
}
