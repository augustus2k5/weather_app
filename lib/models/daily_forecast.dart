import 'package:weather_app/models/weather_icon_mapper.dart';
import 'package:weather_app/models/weather_response.dart';

class DailyForecast {
  final DateTime date;
  final double minTemp;
  final double maxTemp;
  final int weatherCode;
  final String imageUrl;

  const DailyForecast({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherCode,
    required this.imageUrl
  });

  static List<DailyForecast> listFromResponse(WeatherResponse res) {
    final daily = res.dailyForecast;

    final dates = daily.time;
    final maxTemps = daily.maxTemp;
    final minTemps = daily.minTemp;
    final weatherCodes = daily.weatherCode;

    return List.generate(dates.length, (index) {
      return DailyForecast(
        date: DateTime.parse(dates[index]),
        maxTemp: maxTemps[index],
        minTemp: minTemps[index],
        weatherCode: weatherCodes[index],
        imageUrl: WeatherIconMapper.fromCode(weatherCodes[index])
      );
    });
  }
}
