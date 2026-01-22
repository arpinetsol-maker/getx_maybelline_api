import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/product.dart';

class RemoteService {
  static var client = http.Client();

  static Future<List<Welcome>> fetchProduct() async {
    try {
      var response = await client.get(
        Uri.parse(
          'https://makeup-api.herokuapp.com/api/v1/products.json?brand=maybelline',
        ),
      );

      if (response.statusCode == 200) {
        return welcomeFromJson(response.body);
      } else {
        return <Welcome>[];
      }
    }
    catch (e) {
      print(e);
      return <Welcome>[];
    }
  }
}
