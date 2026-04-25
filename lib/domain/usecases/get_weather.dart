import '../repos/weather_repository.dart';
import '../../data/models/weather_model.dart';

class GetWeather {
  final WeatherRepository repository;

  GetWeather(this.repository);

  Future<WeatherModel> call(String city) {
    return repository.getCurrentWeather(city);
  }
}