import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';

class WeatherRemoteDataSource {
  Future<WeatherModel> getCurrentWeather(String city) async {
    final url =
        "${ApiConstants.baseUrl}/weather?q=$city&appid=${ApiConstants.apiKey}&units=metric";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Failed to load weather");
    }
  }

  Future<List<ForecastModel>> get5DayForecast(String city) async {
    final url =
        "${ApiConstants.baseUrl}/forecast?q=$city&appid=${ApiConstants.apiKey}&units=metric";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      List list = data['list'];

      List<ForecastModel> forecastList = [];

      for (int i = 0; i < list.length; i += 8) {
        forecastList.add(ForecastModel.fromJson(list[i]));
      }

      return forecastList;
    } else {
      throw Exception("Failed to load forecast");
    }
  }
}