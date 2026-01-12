import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart'; // Adjust the import path if your weather.dart is located elsewhere

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a valid JSON response from OpenWeatherMap', () {
      // 1. Arrange: A realistic sample JSON response for Manila from OpenWeatherMap.
      // This JSON string represents the structure of the data you get from the API.
      const String manilaJsonResponse = '''
      {
        "coord": {
          "lon": 120.9822,
          "lat": 14.6042
        },
        "weather": [
          {
            "id": 803,
            "main": "Clouds",
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "base": "stations",
        "main": {
          "temp": 30.25,
          "feels_like": 35.25,
          "temp_min": 29.88,
          "temp_max": 30.25,
          "pressure": 1009,
          "humidity": 69
        },
        "visibility": 10000,
        "wind": {
          "speed": 3.6,
          "deg": 130
        },
        "clouds": {
          "all": 75
        },
        "dt": 1668484800,
        "sys": {
          "type": 1,
          "id": 8160,
          "country": "PH",
          "sunrise": 1668463327,
          "sunset": 1668504499
        },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // 2. Act: Decode the JSON string and use the Weather.fromJson factory.
      final Map<String, dynamic> jsonMap = jsonDecode(manilaJsonResponse);
      final Weather manilaWeather = Weather.fromJson(jsonMap);

      // 3. Assert: Verify that the Weather object was created with the correct data.
      expect(manilaWeather, isA<Weather>());
      expect(manilaWeather.city, 'Manila');
      expect(manilaWeather.temperature, 30.25);
      expect(manilaWeather.description, 'Clouds');
      expect(manilaWeather.humidity, 69);
      expect(manilaWeather.windSpeed, 3.6);
    });

    test('should handle missing or null fields gracefully', () {
      // Arrange: A JSON with potentially missing data
      const String incompleteJsonResponse = '''
      {
        "name": "NoDataCity",
        "main": {
          "temp": null
        },
        "weather": []
      }
      ''';

      // Act
      final Map<String, dynamic> jsonMap = jsonDecode(incompleteJsonResponse);
      final Weather weather = Weather.fromJson(jsonMap);

      // Assert: Check for default or null values based on your model's implementation.
      // Assuming your model sets defaults for missing values.
      expect(weather.city, 'NoDataCity');
      expect(weather.temperature, 0.0); // Assuming a default of 0.0
      expect(weather.description, ''); // Assuming a default empty string
      expect(weather.humidity, 0); // Assuming a default of 0
      expect(weather.windSpeed, 0.0); // Assuming a default of 0.0
    });
  });
}
