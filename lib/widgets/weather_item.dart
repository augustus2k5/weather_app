import 'package:flutter/material.dart';
import 'package:weather_app/models/city.dart';

class WeatherItem extends StatelessWidget {
  const WeatherItem({
    super.key,
    required this.selectedCity,
    required this.value,
    required this.unit,
    required this.text,
    required this.imageUrl,
  });

  final City selectedCity;
  final String value;
  final String unit;
  final String text;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(text, style: TextStyle(fontWeight: FontWeight.bold)),
        Container(
          decoration: BoxDecoration(
            color: Color(0xffE0E8F8),
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
          width: 60,
          height: 60,
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Image.asset(imageUrl),
        ),
        Text(selectedCity.weather == null ? "" : value + unit),
      ],
    );
  }
}