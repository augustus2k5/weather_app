class WeatherIconMapper {
  static String fromCode(int code) {
    if (code == 0) {
      return 'assets/clear.png';
    }

    if (code >= 1 && code <= 3) {
      return 'assets/lightcloud.png';
    }

    if (code >= 45 && code <= 48) {
      return 'assets/heavycloud.png';
    }

    if (code >= 51 && code <= 55) {
      return 'assets/showers.png';
    }

    if (code >= 56 && code <= 57) {
      return 'assets/drizzle_freezing.jpeg';
    }

    if (code >= 61 && code <= 65) {
      return 'assets/lightrain.png';
    }

    if (code >= 66 && code <= 67) {
      return 'assets/freezing_rain.png';
    }

    if (code >= 71 && code <= 77) {
      return 'assets/snow.png';
    }

    if (code >= 80 && code <= 82) {
      return 'assets/heavyrain.png';
    }

    if (code >= 95) {
      return 'assets/thunderstorm.png';
    }

    return 'assets/clear.png'; // fallback
  }
}
