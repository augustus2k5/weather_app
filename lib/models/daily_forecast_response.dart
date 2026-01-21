class DailyForecastResponse {
  final List<String> time;
  final List<double> maxTemp;
  final List<double> minTemp;
  final List<int> weatherCode;

  const DailyForecastResponse({
    required this.time,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherCode,
  });

  factory DailyForecastResponse.fromJson(Map<String, dynamic> json) {
    return DailyForecastResponse(
      time: List<String>.from(json['time']),
      maxTemp: List<double>.from(json['temperature_2m_max']),
      minTemp: List<double>.from(json['temperature_2m_min']),
      weatherCode: List<int>.from(json['weathercode']),
    );
  }
}
