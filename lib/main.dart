import 'package:flutter/material.dart';
import 'package:weather_app/ui/get_started.dart';

void main() {
  runApp(MaterialApp(home: GetStarted(), debugShowCheckedModeBanner: false,));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const GetStarted(),
      debugShowCheckedModeBanner: false,
    );
  }
}
