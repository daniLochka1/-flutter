import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/dog.dart';

class DogApi {
  static Future<Dog> fetchRandomDog() async {
    final response = await http
        .get(Uri.parse('https://dog.ceo/api/breeds/image/random'));

    if (response.statusCode == 200) {
      return Dog.fromJson(json.decode(response.body));
    } else {
      throw Exception(
          'Failed to load dog. Status code: ${response.statusCode}');
    }
  }
}