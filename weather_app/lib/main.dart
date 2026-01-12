import 'package:flutter/material.dart';
// 1. Import your WeatherScreen file
import 'package:weather_app/screens/weather_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false, // Optional: Hides the debug banner
      // 2. Set the home property to WeatherScreen to make it the default page
      home: const WeatherScreen(),
    );
  }
}
