import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/sunrise_data.dart';

class SunriseApi {
  static const String _baseUrl = 'https://api.sunrise-sunset.org/json';

  static Future<Sunrise> getSunriseData({
    required double latitude,
    required double longitude,
  }) async {
    final response = await http.get(
      Uri.parse('$_baseUrl?lat=$latitude&lng=$longitude&formatted=0'),
    );

    if (response.statusCode == 200) {
      return Sunrise.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load sunrise data: ${response.statusCode}');
    }
  }
}