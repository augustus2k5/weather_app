import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/controllers/weather_controller.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/models/constants.dart';

import 'package:weather_app/models/weather_text_mapper.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/ui/detail_page.dart';
import 'package:weather_app/widgets/weather_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  var selectedcities = City.getSelectedCities();
  late City selectedCity;
  late final WeatherController _controller;

  @override
  void initState() {
    super.initState();
    selectedCity = selectedcities.first;
    _controller = WeatherController(WeatherService());
    _loadWeather();
  }

  Future<void> _loadWeather() async {
    await _controller.fetchCitiesWeather(selectedcities);
    setState(() {});
  }

  final Shader linearGradient = const LinearGradient(
    colors: <Color>[Color(0xffABCFF2), Color(0xff9AC6F3)],
  ).createShader(const Rect.fromLTWH(0, 0, 200, 70));

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    var constants = Constants();

    if (selectedCity.weather == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          Container(
            color: Colors.white,
            width: size.width,
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [
                ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                  child: Image.asset("assets/profile.png"),
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset("assets/pin.png", width: 30, height: 30),
                    DropdownButtonHideUnderline(
                      child: DropdownButton(
                        value: selectedCity,
                        items: selectedcities.map((city) {
                          return DropdownMenuItem(
                            value: city,
                            child: Text(city.city),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedCity = value!;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(selectedCity.city, style: TextStyle(fontSize: 45)),
            Text(
              selectedCity.weather!.currentDate,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
            ),
            SizedBox(height: 40),
            Container(
              clipBehavior: Clip.none,
              width: size.width * 0.9,
              height: 210,
              decoration: BoxDecoration(
                color: constants.primaryColor,
                borderRadius: BorderRadius.all(Radius.circular(20)),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: constants.primaryColor.withValues(alpha: 0.5),
                    offset: Offset(0, 25),
                  ),
                ],
              ),

              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: -35,
                    left: 30,
                    child: Image.asset(
                      selectedCity.weather!.imageUrl,
                      width: 150,
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 30,
                    child: Text(
                      WeatherTextMapper.fromCode(
                        selectedCity.weather!.weatherCode,
                      ),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 45,
                    right: 20,
                    child: Text(
                      "${selectedCity.weather!.temperature.ceil()}°C",
                      style: TextStyle(color: Colors.white, fontSize: 45),
                      
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                WeatherItem(
                  selectedCity: selectedCity,
                  value: selectedCity.weather!.humidity.toString(),
                  unit: "%",
                  text: "Humidity",
                  imageUrl: "assets/humidity.png",
                ),
                SizedBox(width: 30),
                WeatherItem(
                  selectedCity: selectedCity,
                  value: selectedCity.weather!.windSpeed.toString(),
                  unit: " km/h",
                  text: "Wind Speed",
                  imageUrl: "assets/windspeed.png",
                ),
                SizedBox(width: 30),
                WeatherItem(
                  selectedCity: selectedCity,
                  value: selectedCity.weather!.cloudCover.toString(),
                  unit: "%",
                  text: "Cloud Cover",
                  imageUrl: "assets/lightcloud.png",
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 200,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return DetailPage(selectedCity: selectedCity,);
                      },
                    ),
                  );
                },
                child: Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: selectedCity.forecast?.length ?? 0,
                    itemBuilder: (context, index) {
                      final cityToday = cityNow(
                        selectedCity.weather!.utcOffsetSeconds,
                      );
                      final selectedDay = selectedCity.forecast![index].date;
                      final isToday = isSameDay(cityToday, selectedDay);
                      return Container(
                        margin: EdgeInsets.only(right: 20, bottom: 10, top: 10),
                        padding: EdgeInsets.symmetric(vertical: 20),
                        width: 80,
                        decoration: BoxDecoration(
                          color: isToday
                              ? constants.primaryColor
                              : Colors.white,
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(0, 1),
                              color: constants.primaryColor.withValues(
                                alpha: 0.5,
                              ),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          children: [
                            Text(
                              "${selectedCity.forecast![index].maxTemp.ceil()}°C",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: isToday ? Colors.white : Colors.black,
                              ),
                            ),
                            Text(
                              "${selectedCity.forecast![index].minTemp.floor()}°C",
                              style: TextStyle(
                                fontSize: 13,
                                color: isToday
                                    ? Colors.white.withValues(alpha: .7)
                                    : Colors.grey,
                              ),
                            ),
                            SizedBox(height: 10),
                            Image.asset(
                              selectedCity.forecast![index].imageUrl,
                              width: 50,
                              height: 50,
                            ),
                            SizedBox(height: 10),
                            Text(
                              isToday
                                  ? "Today"
                                  : DateFormat.E().format(selectedDay),
                              style: TextStyle(
                                color: isToday ? Colors.white : Colors.black,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

bool isSameDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

DateTime cityNow(int offsetSeconds) {
  final utcNow = DateTime.now().toUtc();
  return utcNow.add(Duration(seconds: offsetSeconds));
}
