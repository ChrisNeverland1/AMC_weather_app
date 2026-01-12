import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model Test', () {
    test('should return a valid Weather model from Manila OpenWeatherMap JSON', () {
      // 1. Realistic JSON Sample from OpenWeatherMap for Manila
      final Map<String, dynamic> jsonMap = {
        "name": "Manila",
        "main": {
          "temp": 31.02,
          "humidity": 62,
        },
        "weather": [
          {
            "main": "Clouds",
          }
        ],
        "wind": {
          "speed": 4.63,
        },
      };

      // 2. Act: Call the fromJson method
      final result = Weather.fromJson(jsonMap);

      // 3. Assert: Matching your specific model fields
      expect(result.cityName, 'Manila');
      expect(result.temperature, 31.02);
      expect(result.description, 'Clouds'); // Maps to json['weather'][0]['main']
      expect(result.humidity, 62);
      expect(result.windSpeed, 4.63);
    });

    test('should handle missing fields and use default values', () {
      // Testing the "?? 'unknown'" and "?? 0" logic in your fromJson
      final Map<String, dynamic> emptyJson = {
        "weather": [{}], // Empty weather object
        "main": {},      // Empty main object
        "wind": {},      // Empty wind object
      };

      final result = Weather.fromJson(emptyJson);

      expect(result.cityName, 'unknown');
      expect(result.temperature, 0.0);
      expect(result.description, 'unknown');
      expect(result.humidity, 0);
      expect(result.windSpeed, 0.0);
    });
  });
}
