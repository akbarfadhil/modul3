import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cuaca',
      home: const WeatherScreen(),
    );
  }
}

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50], 
      appBar: AppBar(
        backgroundColor: Colors.pink[50],
        elevation: 0,
        foregroundColor: Colors.black87,
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Kota
            SizedBox(height: 8),
            Text(
              'Malang',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w500,
              ),
            ),

            SizedBox(height: 28),

            Text(
              '25°',
              style: TextStyle(
                fontSize: 120,
                fontWeight: FontWeight.w400,
                height: 1.0,
              ),
            ),

            SizedBox(height: 36),

            ForecastRow(
              items: [
                ForecastItem(
                  day: 'Minggu',
                  icon: Icons.wb_sunny, 
                  temp: '20°C',
                ),
                ForecastItem(
                  day: 'Senin',
                  icon: Icons.cloud, 
                  temp: '23°C',
                ),
                ForecastItem(
                  day: 'Selasa',
                  icon: Icons.cloud_queue,
                  temp: '22°C',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ForecastRow extends StatelessWidget {
  final List<ForecastItem> items;
  const ForecastRow({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: items
          .map(
            (e) => Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  e.day,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 8),
                Icon(
                  e.icon,
                  size: 40,
                  color: Colors.black87,
                ),
                const SizedBox(height: 8),
                Text(
                  e.temp,
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          )
          .toList(),
    );
  }
}

class ForecastItem {
  final String day;
  final IconData icon;
  final String temp;

  const ForecastItem({
    required this.day,
    required this.icon,
    required this.temp,
  });
}
