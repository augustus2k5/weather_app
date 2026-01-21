import 'package:intl/intl.dart';
import 'package:weather_app/models/weather_icon_mapper.dart';
import 'package:weather_app/models/weather_response.dart';

class WeatherNow {
  final double temperature;
  final double windSpeed;
  final String currentDate;
  final int weatherCode;
  final int humidity;
  final String imageUrl;
  final int cloudCover;
  final int utcOffsetSeconds;

  const WeatherNow({
    required this.temperature,
    required this.windSpeed,
    required this.currentDate,
    required this.weatherCode,
    required this.humidity,
    required this.imageUrl,
    required this.cloudCover,
    required this.utcOffsetSeconds
  });

  factory WeatherNow.fromResponse(WeatherResponse res) {
    final index = findCurrentHourIndex(res.hourlyWeather.time);
    final date = DateTime.parse(res.currentWeather.currentDate);
    return WeatherNow(
      temperature: res.currentWeather.temperature,
      windSpeed: res.currentWeather.windSpeed,
      currentDate: DateFormat("EEEE, d MMM").format(date),
      weatherCode: res.currentWeather.weatherCode,
      humidity: res.hourlyWeather.humidity[index],
      imageUrl: WeatherIconMapper.fromCode(res.currentWeather.weatherCode),
      cloudCover: res.hourlyWeather.cloudCover[index],
      utcOffsetSeconds: res.utcOffsetSeconds
    );
  }

}

int findCurrentHourIndex(List<String> times) {
    final now = DateTime.now();
    for (int i = 0; i < times.length; i++) {
      final t = DateTime.parse(times[i]);
      if (t.isAfter(now)) {
        return i - 1 < 0 ? 0 : i - 1;
      }
    }
    return times.length - 1;
  }