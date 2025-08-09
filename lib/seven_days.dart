import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ui/widgets/custom_background.dart';
import 'package:ui/widgets/highest_weather.dart';

class SevenDays extends StatelessWidget {
  const SevenDays({super.key});

  // Reusable TextStyle for consistency
  static final TextStyle _whitePoppins = GoogleFonts.poppins(
    color: Colors.white,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle _boldWhitePoppins = GoogleFonts.poppins(
    color: Colors.white,
    fontWeight: FontWeight.w700,
  );

  @override
  Widget build(BuildContext context) {
    // Sample data for 7-day forecast (replace with API data)
    final weatherData = [
      {"temp": "19°C", "time": "12:00", "image": "assets/images/1.png"},
      {"temp": "18°C", "time": "12:00", "image": "assets/images/2.png"},
      {"temp": "18°C", "time": "12:00", "image": "assets/images/3.png"},
      {"temp": "19°C", "time": "12:00", "image": "assets/images/4.png"},
    ];

    return CustomBackground(
      mainChild: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),
              Text(
                "North America",
                style: _boldWhitePoppins.copyWith(fontSize: 24),
              ),
              Text(
                "Max: 24°C  Min: 18°C",
                style: _whitePoppins.copyWith(fontSize: 16),
              ),
              const SizedBox(height: 20),
              Text(
                "7-Days Forecasts",
                style: _boldWhitePoppins.copyWith(fontSize: 20),
              ),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: weatherData.asMap().entries.map((entry) {
                    final index = entry.key;
                    final data = entry.value;
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: HighestWeather(
                        highestWeather: data["temp"]!,
                        time: data["time"]!,
                        images: data["image"]!,
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF3E2D8F),
                      const Color(0xFF9D52AC).withOpacity(0.7),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.cloud, color: Colors.white),
                        const SizedBox(width: 5),
                        Text(
                          "AIR QUALITY",
                          style: _whitePoppins.copyWith(fontSize: 16),
                        ),
                      ],
                    ),
                    Text(
                      "3-Low Health Risk",
                      style: _boldWhitePoppins.copyWith(fontSize: 18),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "See more",
                        style: _whitePoppins.copyWith(color: Color(0xFFDDB130)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Text(
                        "*",
                        style: _boldWhitePoppins.copyWith(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "SUNRISE",
                        style: _whitePoppins.copyWith(fontSize: 14),
                      ),
                      Text(
                        "5:28 AM",
                        style: _whitePoppins.copyWith(fontSize: 16),
                      ),
                      Text(
                        "Sunset: 7:25 PM",
                        style: _whitePoppins.copyWith(fontSize: 14),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "*",
                        style: _boldWhitePoppins.copyWith(
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        "UV INDEX",
                        style: _whitePoppins.copyWith(fontSize: 14),
                      ),
                      Text(
                        "4",
                        style: _boldWhitePoppins.copyWith(fontSize: 16),
                      ),
                      Text(
                        "Moderate",
                        style: _whitePoppins.copyWith(fontSize: 14),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}