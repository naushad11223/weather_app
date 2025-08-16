import 'package:flutter/material.dart';

class ForecastCard extends StatelessWidget {
  final String temp;
  final String day;
  final String imagePath;

  const ForecastCard({
    super.key,
    required this.temp,
    required this.day,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            Color(0x443E2D8F),
            Color(0x449D52AC),
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagePath, height: 40),
          const SizedBox(height: 8),
          Text(
            temp,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            day,
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
