import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/services.dart';
import 'package:flutter/services.dart';

const kH3Text = TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.bold,
  color: Colors.white,
);

const kH2Text = TextStyle(
  fontSize: 20,
  fontWeight: FontWeight.bold,
  color: Colors.white,
);

const kH1Text = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.bold,
  color: Color.fromARGB(182, 255, 255, 255),
);

const kMovieDescriptionText = TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.bold,
  color: Color.fromARGB(182, 255, 255, 255),
);

const kSizeHeight10 = SizedBox(height: 10);

class ApiKey {
  // MUST match the CHANNEL string in MainActivity.kt exactly
  static const _channel = MethodChannel('com.yourapp/api');

  static Future<String> getApiKey() async {
    try {
      final String? apiKey = await _channel.invokeMethod<String>('getApiKey');
      return apiKey?.trim() ?? '';
    } on PlatformException catch (e) {
      print("Failed to get API key: '${e.message}'.");
      return '';
    } catch (e) {
      print("An unexpected error occurred: $e");
      return '';
    }
  }
}
