import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';

import '../models/weather.dart';
import '../models/city.dart';
import '../repo/weather_repo.dart';

final dioProvider = Provider<Dio>((ref) => Dio());

final weatherRepoProvider = Provider<WeatherRepo>((ref) {
  final dio = ref.watch(dioProvider);
  return WeatherRepo(dio);
});

class CityNotifier extends Notifier<City> {
  @override
  City build() {
    return const City(
      name: 'Cairo',
      latitude: 30.04,
      longitude: 31.24,
    );
  }

  void selectCity(City city) {
    state = city;
  }
}

final selectedCityProvider =
NotifierProvider<CityNotifier, City>(CityNotifier.new);

final weatherProvider = FutureProvider<Weather>((ref) async {
  final city = ref.watch(selectedCityProvider);
  final repo = ref.watch(weatherRepoProvider);

  return repo.getWeather(
    city.latitude,
    city.longitude,
  );
});