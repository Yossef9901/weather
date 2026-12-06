 import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/city.dart';
import '../providers/weather_providers.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  static const List<City> cities = [
    City(name: 'Cairo', latitude: 30.04, longitude: 31.24),
    City(name: 'Amman', latitude: 31.95, longitude: 35.93),
    City(name: 'Riyadh', latitude: 24.71, longitude: 46.68),
    City(name: 'Dubai', latitude: 25.20, longitude: 55.27),
    City(name: 'London', latitude: 51.51, longitude: -0.13),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity = ref.watch(selectedCityProvider);
    final weather = ref.watch(weatherProvider);

    final currentCity = cities.firstWhere(
          (city) => city.name == selectedCity.name,
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF6F4EF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'GOOD DAY',
                        style: TextStyle(
                          color: Color(0xFF99958D),
                          fontSize: 12,
                          letterSpacing: 3,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Weather',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF292929),
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.white,
                    child: IconButton(
                      onPressed: () {
                        ref.invalidate(weatherProvider);
                      },
                      icon: const Icon(
                        Icons.refresh,
                        color: Color(0xFFE89B38),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),
 Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<City>(
                    value: currentCity,
                    isExpanded: true,
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      color: Color(0xFFE89B38),
                    ),
                    items: cities.map((city) {
                      return DropdownMenuItem(
                        value: city,
                        child: Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              color: Color(0xFFE89B38),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              city.name,
                              style: const TextStyle(
                                color: Color(0xFF292929),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                    onChanged: (city) {
                      if (city != null) {
                        ref
                            .read(selectedCityProvider.notifier)
                            .selectCity(city);
                      }
                    },
                  ),
                ),
              ),

              const SizedBox(height: 25),

              weather.when(
                loading: () => Container(
                  height: 350,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFFE89B38),
                    ),
                  ),
                ),
 error: (error, stackTrace) => Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.cloud_off_outlined,
                        size: 65,
                        color: Color(0xFFE89B38),
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'Oops! Something went wrong',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Please check your internet connection.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: () {
                          ref.invalidate(weatherProvider);
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Try Again'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE89B38),
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),

                data: (data) {
                  final temperature = data.temperature;

                  final IconData weatherIcon;
                  final String condition;

                  if (temperature >= 30) {
                    weatherIcon = Icons.wb_sunny_rounded;
                    condition = 'Hot Weather';
                  } else if (temperature >= 15) {
                    weatherIcon = Icons.wb_cloudy_rounded;
                    condition = 'Mild Weather';
                  } else {
                    weatherIcon = Icons.ac_unit_rounded;
                    condition = 'Cold Weather';
                  }
return Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFE8C5),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Column(
                          children: [
                            const Text(
                              'CURRENT WEATHER',
                              style: TextStyle(
                                color: Color(0xFF9A7545),
                                letterSpacing: 2,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 15),
                            Text(
                              selectedCity.name,
                              style: const TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF39332A),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Icon(
                              weatherIcon,
                              size: 105,
                              color: const Color(0xFFE89B38),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              '${temperature.toStringAsFixed(1)}°',
                              style: const TextStyle(
                                fontSize: 76,
                                fontWeight: FontWeight.w300,
                                color: Color(0xFF292929),
                              ),
                            ),
                            Text(
                              condition,
                              style: const TextStyle(
                                fontSize: 17,
                                color: Color(0xFF8A765E),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 22),

                      Row(
                        children: [
                          Expanded(
                            child: _weatherInfoCard(
                              icon: Icons.air_rounded,
                              title: 'Wind Speed',
                              value: '${data.windSpeed} km/h',
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: _weatherInfoCard(
                              icon: Icons.thermostat_rounded,
                              title: 'Temperature',
                              value: '${temperature.toStringAsFixed(1)} °C',
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      const Text(
                        'Weather data provided by Open-Meteo',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF99958D),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
 Widget _weatherInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 23,
        horizontal: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 32,
            color: const Color(0xFFE89B38),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF99958D),
            ),
          ),
          const SizedBox(height: 7),
          FittedBox(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF292929),
              ),
            ),
          ),
        ],
      ),
    );
  }
}