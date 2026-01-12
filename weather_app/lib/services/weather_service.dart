import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {
  static const String apiKey = 'ed171907894f1952336a89eba5b63d4d';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    try {
      final String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

      // It's not strictly necessary to set headers for a GET request,
      // but it doesn't hurt.
      final http.Response response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      }
      // CORRECTED: 'else if' should be two separate words.
      else if (response.statusCode == 404) {
        throw Exception('City not found. Please check the spelling.');
      }
      // This handles other errors like 401 (invalid API key) or 500 (server error).
      else {
        // You can include the status code for better debugging.
        throw Exception('Failed to load weather data. Status code: ${response.statusCode}');
      }
    } catch (e) {
      // This catches network errors (like no internet) or other exceptions.
      // Re-throwing the original error can sometimes be more informative.
      throw Exception('An error occurred: $e');
    }
  }
}
