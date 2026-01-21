import 'package:flutter/material.dart';
import 'package:weather_app/models/constants.dart';
import 'package:weather_app/ui/welcome.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    Constants constants = Constants();

    return MaterialApp(
      home: Scaffold(
        backgroundColor: constants.primaryColor.withValues(alpha: 0.8),

        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset("assets/get-started.png"),
              SizedBox(height: 20),
              FilledButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return Welcome();
                      },
                    ),
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: constants.secondaryColor,
                  padding: EdgeInsets.all(15),
                  minimumSize: Size(size.width * 0.6, size.width * 0.1),
                ),
                child: Text("Get Started"),
              ),
            ],
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
