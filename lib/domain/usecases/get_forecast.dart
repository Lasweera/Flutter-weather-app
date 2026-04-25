import '../repos/weather_repository.dart';
import '../../data/models/forecast_model.dart';

class GetForecast {
  final WeatherRepository repository;

  GetForecast(this.repository);

  Future<List<ForecastModel>> call(String city) {
    return repository.getForecast(city);
  }
}