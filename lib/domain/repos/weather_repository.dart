import '../../data/models/weather_model.dart';
import '../../data/models/forecast_model.dart';


abstract class WeatherRepository {
  Future<WeatherModel> getCurrentWeather(String city);
  Future<List<ForecastModel>> getForecast(String city);
}