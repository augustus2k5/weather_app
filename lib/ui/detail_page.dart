import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/models/constants.dart';
import 'package:weather_app/models/weather_text_mapper.dart';
import 'package:weather_app/ui/home.dart';
import 'package:weather_app/ui/welcome.dart';
import 'package:weather_app/widgets/weather_item.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key, required this.selectedCity});

  final City selectedCity;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final Shader linearGradient = const LinearGradient(
    colors: <Color>[Color(0xffABCFF2), Color(0xff9AC6F3)],
  ).createShader(const Rect.fromLTWH(0, 0, 200, 70));
  late City city;

  @override
  void initState() {
    super.initState();
    city = widget.selectedCity;
  }

  @override
  Widget build(BuildContext context) {
    var constants = Constants();
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: constants.secondaryColor,
      appBar: AppBar(
        centerTitle: true,
        title: Text(city.city),
        backgroundColor: constants.secondaryColor,
        elevation: 0,
        actions: [
          Padding(padding: EdgeInsets.only(right: 8)),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Welcome()),
              );
            },
            icon: Icon(Icons.settings),
          ),
        ],
      ),
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 10,
            left: 30,
            right: 30,
            height: 200,
            child: Expanded(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: city.forecast?.length ?? 0,
                itemBuilder: (context, index) {
                  final cityToday = cityNow(city.weather!.utcOffsetSeconds);
                  final selectedDay = city.forecast![index].date;
                  final isToday = isSameDay(cityToday, selectedDay);
                  return Container(
                    width: 80,
                    margin: EdgeInsets.only(right: 20, bottom: 10, top: 10),
                    padding: EdgeInsets.symmetric(vertical: 20),
                    decoration: BoxDecoration(
                      color: isToday ? Colors.blueAccent : Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, 1),
                          blurRadius: 5,
                          color: constants.secondaryColor.withValues(alpha: .5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          "${city.forecast![index].maxTemp.ceil()}°C",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: isToday ? Colors.white : Colors.black,
                          ),
                        ),
                        Text(
                          "${city.forecast![index].minTemp.floor()}°C",
                          style: TextStyle(
                            fontSize: 13,
                            color: isToday
                                ? Colors.white.withValues(alpha: .7)
                                : Colors.grey,
                          ),
                        ),
                        SizedBox(height: 10),
                        Image.asset(
                          city.forecast![index].imageUrl,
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
          Positioned(
            left: 0,
            bottom: 0,

            child: Container(
              clipBehavior: Clip.none,
              width: size.width,
              height: size.height * 0.55,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(50),
                  topRight: Radius.circular(50),
                ),
              ),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: -50,
                    right: 20,
                    left: 20,
                    child: Container(
                      width: size.width * 0.8,
                      height: size.height * .36,
                      decoration: BoxDecoration(
                        color: Colors.lightBlue,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(0, 25),
                            blurRadius: 5,
                            color: Colors.lightBlue.withValues(
                              alpha: .3,
                            ),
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
                              city.weather!.imageUrl,
                              width: 170,
                            ),
                          ),
                          Positioned(
                            bottom: 130,
                            left: 30,
                            child: Text(
                              WeatherTextMapper.fromCode(
                                city.weather!.weatherCode,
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
                              "${city.weather!.temperature.ceil()}°C",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 45,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 20,
                            left: 40,
                            right: 30,
                            child: Row(
                              children: [
                                WeatherItem(
                                  selectedCity: city,
                                  value: city.weather!.humidity.toString(),
                                  unit: "%",
                                  text: "Humidity",
                                  imageUrl: "assets/humidity.png",
                                ),
                                SizedBox(width: 30),
                                WeatherItem(
                                  selectedCity: city,
                                  value: city.weather!.windSpeed.toString(),
                                  unit: " km/h",
                                  text: "Wind Speed",
                                  imageUrl: "assets/windspeed.png",
                                ),
                                SizedBox(width: 30),
                                WeatherItem(
                                  selectedCity: city,
                                  value: city.weather!.cloudCover.toString(),
                                  unit: "%",
                                  text: "Cloud Cover",
                                  imageUrl: "assets/lightcloud.png",
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
