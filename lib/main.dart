import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_storage/get_storage.dart';
import 'data/datasources/weather_remote_datasource.dart';
import 'data/repositories/weather_repository_impl.dart';
import 'domain/usecases/get_weather.dart';
import 'domain/usecases/get_forecast.dart';
import 'presentation/controllers/weather_controller.dart';
import 'presentation/pages/splash_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();

  await dotenv.load(fileName: ".env");

  final dataSource = WeatherRemoteDataSource();
  final repository = WeatherRepositoryImpl(dataSource);

  final usecase = GetWeather(repository);
  final forecastUsecase = GetForecast(repository);

  // Inject controller
  Get.put(WeatherController(usecase, forecastUsecase));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Weather App',

      // Light Theme
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
      ),

      // Dark Theme (we will enhance later with persistence)
      darkTheme: ThemeData(
        brightness: Brightness.dark,
      ),

      themeMode: ThemeMode.system,

      // Start with splash screen
      home: SplashPage(),
    );
  }
}