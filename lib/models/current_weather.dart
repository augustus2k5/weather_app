class CurrentWeather {
  final double temperature;
  final double windSpeed;
  final String currentDate;
  final int weatherCode;

  const CurrentWeather({
    required this.temperature,
    required this.windSpeed,
    required this.currentDate,
    required this.weatherCode,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    return CurrentWeather(
      temperature: json["temperature"],
      windSpeed: json["windspeed"],
      currentDate: json["time"],
      weatherCode: json["weathercode"]
    );
  }
}
