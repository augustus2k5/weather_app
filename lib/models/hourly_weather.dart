class HourlyWeather {
  final List<String> time;
  final List<int> humidity;
  final List<int> cloudCover;

  const HourlyWeather({required this.time, required this.humidity, required this.cloudCover});

  factory HourlyWeather.fromJson(Map<String, dynamic> json) {
    return HourlyWeather(
      time: List<String>.from(json["time"]),
      humidity: List<int>.from(json["relative_humidity_2m"]),
      cloudCover: List<int>.from(json["cloud_cover"])
    );
  }
}
