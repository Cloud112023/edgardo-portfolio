import 'dart:convert';
import 'package:http/http.dart' as http;

const firebaseUrl = 'watchie-481a9-default-rtdb.firebaseio.com';

class FirebaseNetWork {
  static passData(int _id) async {
    final url = Uri.https(firebaseUrl, 'watchie_app.json');

    final response = await http.post(
      url,
      headers: {'Content-type': 'Application/json'},
      body: jsonEncode({'movieID': _id}),
    );

    if (response.statusCode >= 400) {
      throw Exception('failed to pass data ${response.statusCode}');
    }
  }

  static Future<List<int>> getData() async {
    final url = Uri.https(firebaseUrl, 'watchie_app.json');

    final response = await http.get(url);
    if (response.statusCode >= 400) {
      throw Exception('failed to get data ${response.statusCode}');
    }
    Map<String, dynamic>? data = jsonDecode(response.body);

    if (data == null) return [];

    return data.values.map((e) => e['movieID'] as int).toList();
  }

  static removeItem(int id) async {
    final url = Uri.https(firebaseUrl, 'watchie_app.json');

    final response = await http.get(url);
    if (response.statusCode >= 400) {
      throw Exception('Cant get data ${response.statusCode}');
    }

    Map<String, dynamic> data = jsonDecode(response.body);

    if (data.isEmpty) return;

    final entry = data.entries.firstWhere(
      (entry) => entry.value['movieID'] == id,
    );

    final deleteUrl = Uri.https(firebaseUrl, 'watchie_app/${entry.key}.json');

    final deleteResponse = await http.delete(deleteUrl);

    if (deleteResponse.statusCode >= 400) {
      throw Exception('Failed to Delete movie');
    }

    print('remove successful');
  }
}
