import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {
  static const String apiKey = "70ebfbbeccd1ba2f05723bc14905cc3b";
  static const String apiUrl = "https://api.openweathermap.org/data/2.5/weather";

  static Future<Weather> getWeather(String cityName) async {
  try {

    final String url = '$apiUrl?q=$cityName&appid=$apiKey&units=metric';


    final http.Response response = await http.get(Uri.parse(url),
        headers: {'Content-Type': 'application/json'}
    );
    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return Weather.fromJson(data);

    }
    else if (response.statusCode == 404) {
      throw Exception('city not found');

    }
    else {
      throw Exception('failed to load weather data. Status ${response.statusCode}');

    }
  }

  catch(e) {
    throw Exception('Error fetching weather data: $e');
  }

}

}