class WeatherTextMapper {
  static String fromCode(int code) {
    if (code == 0) {
      return 'Clear sky';
    }

    if (code >= 1 && code <= 3) {
      return 'Partly cloudy';
    }

    if (code >= 45 && code <= 48) {
      return 'Fog';
    }

    if (code >= 51 && code <= 55) {
      return 'Drizzle';
    }

    if (code >= 56 && code <= 57) {
      return 'Freezing drizzle';
    }

    if (code >= 61 && code <= 65) {
      return 'Rain';
    }

    if (code >= 66 && code <= 67) {
      return 'Freezing rain';
    }

    if (code >= 71 && code <= 77) {
      return 'Snow';
    }

    if (code >= 80 && code <= 82) {
      return 'Rain showers';
    }

    if (code >= 95) {
      return 'Thunderstorm';
    }

    return 'Clear sky';
  }
}
