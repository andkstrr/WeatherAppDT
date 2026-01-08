import 'package:flutter/material.dart';
import 'package:weather_app/pages/weather_page.dart';

void main() => runApp(MaterialApp(
  home: WeatherApp(),
));

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      home: WeatherPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}