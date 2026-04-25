import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter/material.dart';
import '../../domain/usecases/get_weather.dart';
import '../../domain/usecases/get_forecast.dart';
import '../../data/models/weather_model.dart';
import '../../data/models/forecast_model.dart';

class WeatherController extends GetxController {
  final GetWeather getWeather;
  final GetForecast getForecast;

  WeatherController(this.getWeather, this.getForecast);

  final box = GetStorage();
  static const String _lastCityKey = 'last_city';
  static const String _themeKey = 'is_dark_mode';

  final isLoading = false.obs;
  final errorMessage = ''.obs;

  final weather = Rxn<WeatherModel>();
  final forecastList = <ForecastModel>[].obs;

  final isCelsius = true.obs;
  final isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();

    _loadSavedCity();
    _loadSavedTheme();
  }

  void _loadSavedCity() {
    final savedCity = box.read(_lastCityKey);

    if (savedCity != null && savedCity.toString().isNotEmpty) {
      fetchWeather(savedCity);
    }
  }

  void _loadSavedTheme() {
    final savedTheme = box.read(_themeKey);

    if (savedTheme != null) {
      isDarkMode.value = savedTheme;
      Get.changeThemeMode(
        isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
      );
    }
  }

  Future<void> fetchWeather(String city) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      // Save last city
      box.write(_lastCityKey, city);

      final weatherResult = await getWeather(city);
      final forecastResult = await getForecast(city);

      weather.value = weatherResult;
      forecastList.assignAll(forecastResult);

    } catch (e) {
      errorMessage.value = _handleError(e);
    } finally {
      isLoading.value = false;
    }
  }

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;

    box.write(_themeKey, isDarkMode.value);

    Get.changeThemeMode(
      isDarkMode.value ? ThemeMode.dark : ThemeMode.light,
    );
  }

  void toggleUnit() {
    isCelsius.value = !isCelsius.value;
  }

  double convertTemp(double temp) {
    if (isCelsius.value) return temp;
    return (temp * 9 / 5) + 32;
  }

  String getWeatherIcon(String? condition) {
    if (condition == null || condition.isEmpty) return '🌡️';

    final c = condition.toLowerCase().trim();

    if (c.contains('clear')) return '☀️';
    if (c.contains('cloud')) return '☁️';
    if (c.contains('rain') || c.contains('drizzle')) return '🌧️';
    if (c.contains('thunder')) return '⛈️';
    if (c.contains('snow')) return '❄️';

    if (c.contains('mist') ||
        c.contains('fog') ||
        c.contains('haze') ||
        c.contains('smoke') ||
        c.contains('dust')) {
      return '🌫️';
    }

    return '🌡️';
  }

  String _handleError(dynamic e) {
    final error = e.toString().toLowerCase();

    if (error.contains('socket')) {
      return 'No internet connection';
    } else if (error.contains('404')) {
      return 'City not found';
    } else {
      return 'Something went wrong';
    }
  }
}