import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/city.dart';
import '../models/weather_response.dart';

class WeatherService {
  Future<WeatherResponse> fetchWeather(City city) async {
    final uri = Uri.parse(
      "https://api.open-meteo.com/v1/forecast"
      "?latitude=${city.latitude}"
      "&longitude=${city.longtitude}"
      "&current_weather=true"
      "&hourly=relative_humidity_2m,cloud_cover"
      "&daily=temperature_2m_max,temperature_2m_min,weathercode"
      "&timezone=auto",
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Failed to load weather');
    }

    return WeatherResponse.fromJson(jsonDecode(response.body));
  }
}
