import '../../domain/repos/weather_repository.dart';
import '../datasources/weather_remote_datasource.dart';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;

  WeatherRepositoryImpl(this.remoteDataSource);

  @override
  Future<WeatherModel> getCurrentWeather(String city) {
    return remoteDataSource.getCurrentWeather(city);
  }

  @override
  Future<List<ForecastModel>> getForecast(String city) {
    return remoteDataSource.get5DayForecast(city);
  }
}