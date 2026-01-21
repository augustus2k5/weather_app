import 'package:weather_app/models/current_weather.dart';
import 'package:weather_app/models/daily_forecast_response.dart';
import 'package:weather_app/models/hourly_weather.dart';

class WeatherResponse {
  final CurrentWeather currentWeather;
  final HourlyWeather hourlyWeather;
  final DailyForecastResponse dailyForecast;
  final int utcOffsetSeconds;

  const WeatherResponse({
    required this.currentWeather,
    required this.hourlyWeather,
    required this.dailyForecast,
    required this.utcOffsetSeconds
  });

  factory WeatherResponse.fromJson(Map<String, dynamic> json) {
    return WeatherResponse(
      currentWeather: CurrentWeather.fromJson(json["current_weather"]),
      hourlyWeather: HourlyWeather.fromJson(json["hourly"]),
      dailyForecast: DailyForecastResponse.fromJson(json["daily"]),
      utcOffsetSeconds: json["utc_offset_seconds"]
    );
  }
}
