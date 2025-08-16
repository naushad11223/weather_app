import 'package:flutter/material.dart';
import '../widgets/forecast_card.dart';
import '../widgets/info_card.dart';

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF3E2D8F),
            Color(0xFF9D52AC),
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                const Text(
                  "North America",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  "Max: 24°   Min: 18°",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 25),

                const Text(
                  "7-Days Forecasts",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),

                SizedBox(
                  height: 142,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: const [
                      ForecastCard(temp: "19°C", day: "Mon", imagePath: "assets/images/sun.png"),
                      ForecastCard(temp: "18°C", day: "Tue", imagePath: "assets/images/cloud.png"),
                      ForecastCard(temp: "18°C", day: "Wed", imagePath: "assets/images/cloud.png"),
                      ForecastCard(temp: "19°C", day: "Thu", imagePath: "assets/images/sun.png"),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Air Quality Box
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 100),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF3E2D8F),
                        Color(0xFF9D52AC),
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "AIR QUALITY",
                        style: TextStyle(color: Colors.white70),
                      ),
                      SizedBox(height: 10,
                      width: 352,),

                      Text(
                        "3 - Low Health Risk",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "See more →",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30,
                width:20 ,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    InfoCard(
                      title: "SUNRISE",
                      value: "5:28 AM\nSunset:7:25 PM",
                      imagePath: "assets/images/uv.png",
                    ),
                    InfoCard(
                      title: "UV INDEX",
                      value: "4\nModerate",
                      imagePath: "assets/images/uv.png",
                    ),
                  ],
                ),

                const SizedBox(
                  height: 30,
                  width: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
