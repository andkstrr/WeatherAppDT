// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:weather_app/models/weather_model.dart';
import 'package:weather_app/services/weather_service.dart';
import 'package:weather_app/widgets/info_card.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  Weather? _weather;
  bool _isLoading = false;

  Future<void> _getWeather(String city) async {
    setState(() {
      _isLoading = true;
    });
    try {
      final service = WeatherService(
        apiKey: "6dfcf19034b7347d829883738a4e820a",
      );
      final weather = await service.fetchWeather(city);
      setState(() {
        _weather = weather;
      });
    } catch (e) {
      setState(() {
        _weather = null;
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  String get animation {
    final main = _weather?.mainCondition.toLowerCase() ?? "";

    switch (main) {
      case 'clouds':
        return 'assets/icons/cloudy.json';
      case 'rain':
        return 'assets/icons/rainy.json';
      case 'clear':
        return 'assets/icons/sunny.json';
      case 'snow':
        return 'assets/icons/snowy.json';
      case 'storm':
        return 'assets/icons/storm.json';
      case 'mist':
      case 'fog':
      case 'haze':
      default:
        return 'assets/icons/cloudy.json';
    }
  }

  LinearGradient getBackgroundGradient() {
    final condition = _weather?.mainCondition.toLowerCase();
    switch (condition) {
      case "clear":
        return const LinearGradient(
          colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "clouds":
        return LinearGradient(
          colors: [Colors.blueGrey.shade300, Colors.blueGrey.shade100],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "rain":
        return LinearGradient(
          colors: [Colors.indigo.shade800, Colors.blueGrey.shade600],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "thunderstorm":
        return const LinearGradient(
          colors: [Color(0xFF373B44), Color(0xFF4286f4)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "snow":
        return const LinearGradient(
          colors: [Colors.white, Colors.blueAccent],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      case "mist":
      case "fog":
      case "haze":
        return LinearGradient(
          colors: [Colors.grey.shade400, Colors.grey.shade200],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
      default:
        return const LinearGradient(
          colors: [Colors.grey, Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Container(
        constraints: const BoxConstraints.expand(),
        decoration: BoxDecoration(gradient: getBackgroundGradient()),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 25.0,
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // Search Bar
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: TextField(
                      onSubmitted: (value) {
                        if (value.isNotEmpty) {
                          _getWeather(value);
                        }
                      },
                      style: GoogleFonts.onest(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        hintText: 'Search city...',
                        hintStyle: GoogleFonts.onest(
                          color: Colors.grey,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.only(top: 12),
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  // City Name
                  Text(
                    _weather?.cityName ?? 'Location is not defined',
                    style: GoogleFonts.onest(
                      color: Colors.black,
                      fontSize: 35,
                      height: 1.2,
                      wordSpacing: 0.25,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    height: 200,
                    width: 200,
                    child: Lottie.asset(animation),
                  ),
                  // SizedBox(height: 15),
                  Text(
                    "${_weather?.temperature.round() ?? '--'}°C",
                    style: GoogleFonts.onest(
                      color: Colors.black87,
                      fontSize: 70,
                      height: 1.2,
                      wordSpacing: 0.25,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    _weather?.mainCondition ?? '--',
                    style: GoogleFonts.onest(
                      color: Colors.black87,
                      fontSize: 25,
                      height: 1.2,
                      wordSpacing: 0.25,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InfoCard(
                        icon: Icons.water_drop,
                        iconColor: Colors.blue,
                        textValue: _weather != null
                            ? '${_weather!.humidity}%'
                            : '--',
                        textLabel: 'Humidity',
                        labelFontSize: 14,
                        valueFontSize: 16,
                      ),

                      InfoCard(
                        icon: Icons.air,
                        iconColor: Colors.green,
                        textValue: _weather != null
                            ? '${_weather!.windSpeed} km/h'
                            : '--',
                        textLabel: 'Wind',
                        labelFontSize: 14,
                        valueFontSize: 16,
                      ),

                      InfoCard(
                        icon: Icons.thermostat,
                        iconColor: Colors.red,
                        textValue: _weather != null
                            ? '${_weather!.feelsLike.round()}°C'
                            : '--',
                        textLabel: 'Feels Like',
                        labelFontSize: 14,
                        valueFontSize: 16,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
