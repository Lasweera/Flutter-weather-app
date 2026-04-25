import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mockito/mockito.dart';

import 'package:weather_app/presentation/controllers/weather_controller.dart';
import 'mocks/mocks.mocks.dart';

void main() {
  late WeatherController controller;
  late MockGetWeather mockGetWeather;
  late MockGetForecast mockGetForecast;

  setUp(() {
    Get.testMode = true;

    mockGetWeather = MockGetWeather();
    mockGetForecast = MockGetForecast();

    controller = WeatherController(
      mockGetWeather,
      mockGetForecast,
    );
  });

  group('WeatherController Unit Tests', () {

    test('Initial unit should be Celsius', () {
      expect(controller.isCelsius.value, true);
    });

    test('Toggle unit should switch Celsius to Fahrenheit', () {
      final initial = controller.isCelsius.value;

      controller.toggleUnit();

      expect(controller.isCelsius.value, !initial);
    });

    test('Toggle unit should switch back correctly', () {
      controller.isCelsius.value = true;

      controller.toggleUnit();
      controller.toggleUnit();

      expect(controller.isCelsius.value, true);
    });

    test('convertTemp returns same value in Celsius mode', () {
      controller.isCelsius.value = true;

      final result = controller.convertTemp(30);

      expect(result, 30);
    });

    test('convertTemp converts Fahrenheit correctly', () {
      controller.isCelsius.value = false;

      final result = controller.convertTemp(0);

      expect(result, 32);
    });
  });
}