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
      title: 'Weather App',
      home: Scaffold(

        backgroundColor: Colors.white,

        body: Padding(
          padding: EdgeInsets.symmetric(vertical: 64.0, horizontal: 24.0),
          child: Column(

            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              const Column(
                children: [
                  Text(
                    'Malang',
                    style: TextStyle(fontSize: 38),
                  ),
                  SizedBox(height: 16),
                  Text(
                    '25°',
                    style: TextStyle(fontSize: 88),
                  ),
                ],
              ),


              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  _buildWeatherColumn(
                    day: 'Minggu',
                    icon: Icons.wb_sunny,
                    temp: '20°C',
                  ),

                  _buildWeatherColumn(
                    day: 'Senin',
                    icon: Icons.cloudy_snowing,
                    temp: '23°C',
                  ),

                  _buildWeatherColumn(
                    day: 'Selasa',
                    icon: Icons.cloud,
                    temp: '22°C',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherColumn({required String day, required IconData icon, required String temp}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          day,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        Icon(
          icon,
          color: Colors.black87,
          size: 40,
        ),
        const SizedBox(height: 8),
        Text(
          temp,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}