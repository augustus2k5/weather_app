import 'package:weather_app/models/daily_forecast.dart';
import 'package:weather_app/models/weather_now.dart';

class City {
  bool isSelected;
  String city;
  String country;
  bool isDefault;
  double latitude;
  double longtitude;
  WeatherNow? weather;
  List<DailyForecast>? forecast;

  City({
    required this.isSelected,
    required this.city,
    required this.country,
    required this.isDefault,
    required this.latitude,
    required this.longtitude,
    this.weather,
    this.forecast,
  });

  static List<City> citiesList = [
    City(
      isSelected: false,
      city: "Hanoi",
      country: "VietNam",
      isDefault: false,
      latitude: 21.028511,
      longtitude: 105.804817,
    ),
    City(
      isSelected: false,
      city: 'London',
      country: 'United Kindgom',
      isDefault: false,
      latitude: 51.50735,
      longtitude: -0.12776,
    ),
    City(
      isSelected: false,
      city: 'Tokyo',
      country: 'Japan',
      isDefault: false,
      latitude: 35.652832,
      longtitude: 139.839478,
    ),
    City(
      isSelected: false,
      city: 'Edinburgh',
      country: 'India',
      isDefault: false,
      latitude: 55.953521,
      longtitude: -3.188267,
    ),
    City(
      isSelected: false,
      city: 'Beijing',
      country: 'China',
      isDefault: false,
      latitude: 39.916668,
      longtitude: 116.383331,
    ),
    City(
      isSelected: false,
      city: 'Paris',
      country: 'France',
      isDefault: false,
      latitude: 48.864716,
      longtitude: 2.349014,
    ),
    City(
      isSelected: false,
      city: 'Rome',
      country: 'Italy',
      isDefault: false,
      latitude: 41.902782,
      longtitude: 12.496366,
    ),
    City(
      isSelected: false,
      city: 'Seoul',
      country: 'South Korea',
      isDefault: false,
      latitude: 37.5326,
      longtitude: 127.024612,
    ),
    City(
      isSelected: false,
      city: 'Amsterdam',
      country: 'Netherlands',
      isDefault: false,
      latitude: 52.377956,
      longtitude: 4.897070,
    ),
    City(
      isSelected: false,
      city: 'Barcelona',
      country: 'Spain',
      isDefault: false,
      latitude: 41.390205,
      longtitude: 2.154007,
    ),
    City(
      isSelected: false,
      city: 'Miami',
      country: 'United States',
      isDefault: false,
      latitude: 25.761681,
      longtitude: -80.191788,
    ),
    City(
      isSelected: false,
      city: 'Vienna',
      country: 'Austria',
      isDefault: false,
      latitude: 48.2085,
      longtitude: 16.3721,
    ),
    City(
      isSelected: false,
      city: 'Berlin',
      country: 'Germany',
      isDefault: false,
      latitude: 52.520008,
      longtitude: 13.404954,
    ),
    City(
      isSelected: false,
      city: 'Toronto',
      country: 'Canada',
      isDefault: false,
      latitude: 43.65323,
      longtitude: -79.38318,
    ),
    City(
      isSelected: false,
      city: 'Brussels',
      country: 'Belgium',
      isDefault: false,
      latitude: 50.847767,
      longtitude: 4.349394,
    ),
    City(
      isSelected: false,
      city: 'Nairobi',
      country: 'Kenya',
      isDefault: false,
      latitude: -1.286389,
      longtitude: 36.817223,
    ),
  ];

  static List<City> getSelectedCities() {
    var cities = City.citiesList;
    return cities.where((city) => city.isSelected == true).toList();
  }
}
