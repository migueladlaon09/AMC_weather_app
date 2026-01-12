// test/weather_model_test.dart

import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a realistic Manila JSON sample', () {
      // Arrange
      const String realisticManilaJson = '''
      {
        "weather": [
          {
            "main": "Clouds",
            "description": "broken clouds"
          }
        ],
        "main": {
          "temp": 29.99,
          "humidity": 79
        },
        "wind": {
          "speed": 2.57
        },
        "name": "Manila"
      }
      ''';

      // Act
      final Map<String, dynamic> jsonMap = jsonDecode(realisticManilaJson);
      final Weather weather = Weather.fromJson(jsonMap);

      // Assert
      expect(weather.city, 'Manila');
      expect(weather.temperature, 29.99);
      expect(weather.description, 'Clouds');
      expect(weather.humidity, 79);
      expect(weather.windSpeed, 2.57);
    });

    // --- THIS TEST HAS BEEN FIXED ---
    test('should provide a default value when the weather list is empty', () {
      // Arrange: A JSON where the 'weather' list is present but empty.
      // This prevents the 'NoSuchMethodError' and correctly tests the fallback logic.
      const String minimalJson = '''
      {
        "name": "Baguio",
        "weather": [], 
        "main": {"temp": 18.5, "humidity": 60},
        "wind": {"speed": 1.5}
      }
      ''';

      // Act
      final Map<String, dynamic> jsonMap = jsonDecode(minimalJson);
      final Weather weather = Weather.fromJson(jsonMap);

      // Assert
      expect(weather.city, 'Baguio');
      expect(weather.temperature, 18.5);
      // Now we are correctly testing the fallback behavior.
      expect(weather.description, 'Unknown');
      expect(weather.humidity, 60);
      expect(weather.windSpeed, 1.5);
    });
  });
}
