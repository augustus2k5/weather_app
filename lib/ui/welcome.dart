import 'package:flutter/material.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/models/constants.dart';
import 'package:weather_app/ui/home.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  Constants constants = Constants();

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    List<City> selectedcities = City.getSelectedCities();
    List<City> cities = City.citiesList
        .where((city) => city.isDefault == false)
        .toList();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: constants.primaryColor,
        title: Center(child: Text("${selectedcities.length} is selected")),
      ),
      body: ListView.builder(
        itemCount: cities.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(left: 10, top: 20, right: 10),
            padding: EdgeInsets.all(12),
            width: size.width,
            height: size.height * 0.08,
            decoration: BoxDecoration(
              color: constants.secondaryColor.withValues(alpha: 0.7),
              border: Border.all(
                color: constants.secondaryColor.withValues(alpha: .4),
                width: 2,
              ),
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  cities[index].isSelected = !cities[index].isSelected;
                });
              },
              child: Row(
                children: [
                  Image.asset(
                    cities[index].isSelected == false
                        ? "assets/unchecked.png"
                        : "assets/checked.png",
                  ),
                  SizedBox(width: 12),
                  Text(cities[index].city, style: TextStyle(fontSize: 17)),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return HomePage();
              },
            ),
          );
        },
        child: Icon(Icons.pin_drop),
      ),
    );
  }
}
