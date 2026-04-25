import 'package:mockito/annotations.dart';
import 'package:weather_app/domain/usecases/get_weather.dart';
import 'package:weather_app/domain/usecases/get_forecast.dart';

@GenerateMocks([
  GetWeather,
  GetForecast,
])
void main() {}