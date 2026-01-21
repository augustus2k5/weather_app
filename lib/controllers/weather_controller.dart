import 'package:flutter/material.dart';

import '../models/city.dart';
import '../models/weather_now.dart';
import '../models/daily_forecast.dart';
import '../services/weather_service.dart';

class WeatherController {
  final WeatherService _weatherService;

  WeatherController(this._weatherService);

  Future<void> fetchCitiesWeather(List<City> cities) async {
    for (final city in cities) {
      try {
        final weather = await _weatherService.fetchWeather(city);
        city.weather = WeatherNow.fromResponse(weather);
        city.forecast = DailyForecast.listFromResponse(weather);
      } catch (e) {
        debugPrint('Failed to fetch ${city.city}: $e');
      }
    }
  }
}
