import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/weather_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final controller = Get.find<WeatherController>();
  final TextEditingController cityController = TextEditingController();

  Color getTextColor() {
    return controller.isDarkMode.value ? Colors.white : Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        return Container(
          decoration: BoxDecoration(
            gradient: controller.isDarkMode.value
                ? const LinearGradient(
              colors: [Color(0xFF1C1C1C), Color(0xFF2C2C2C)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            )
                : const LinearGradient(
              colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Weather",
                        style: TextStyle(
                          fontSize: 24,
                          color: getTextColor(),
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Row(
                        children: [
                          IconButton(
                            icon: Icon(
                              controller.isDarkMode.value
                                  ? Icons.light_mode
                                  : Icons.dark_mode,
                              color: Colors.white,
                            ),
                            onPressed: controller.toggleTheme,
                          ),

                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                _unitButton("°C", controller.isCelsius.value, () {
                                  if (!controller.isCelsius.value) {
                                    controller.toggleUnit();
                                  }
                                }),
                                _unitButton("°F", !controller.isCelsius.value, () {
                                  if (controller.isCelsius.value) {
                                    controller.toggleUnit();
                                  }
                                }),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: TextField(
                      controller: cityController,
                      style: TextStyle(color: getTextColor()),
                      decoration: InputDecoration(
                        hintText: "Search city...",
                        hintStyle: TextStyle(
                          color: controller.isDarkMode.value
                              ? Colors.white70
                              : Colors.black54,
                        ),
                        prefixIcon: const Icon(Icons.search, color: Colors.white),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.all(16),
                      ),
                      onSubmitted: (value) {
                        if (value.trim().isNotEmpty) {
                          controller.fetchWeather(value.trim());
                        }
                      },
                    ),
                  ),

                  const SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: () {
                      final city = cityController.text.trim();
                      if (city.isNotEmpty) {
                        controller.fetchWeather(city);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blue,
                    ),
                    child: const Text(
                      "Search",
                      style: TextStyle(color: Colors.black),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Expanded(
                    child: controller.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : controller.errorMessage.isNotEmpty
                        ? Center(
                      child: Text(
                        controller.errorMessage.value,
                        style: TextStyle(color: getTextColor()),
                      ),
                    )
                        : controller.weather.value == null
                        ? Center(
                      child: Text(
                        "Search a city to begin",
                        style: TextStyle(color: getTextColor()),
                      ),
                    )
                        : _buildWeatherContent(),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildWeatherContent() {
    final weather = controller.weather.value!;
    final temp = controller.convertTemp(weather.temperature);

    return SingleChildScrollView(
      child: Column(
        children: [

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Text(
                  weather.cityName,
                  style: TextStyle(
                    fontSize: 22,
                    color: getTextColor(),
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  controller.getWeatherIcon(weather.condition),
                  style: const TextStyle(fontSize: 50),
                ),

                const SizedBox(height: 10),

                Text(
                  "${temp.toStringAsFixed(1)} ${controller.isCelsius.value ? '°C' : '°F'}",
                  style: TextStyle(
                    fontSize: 36,
                    color: getTextColor(),
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  weather.condition.capitalizeFirst ?? '',
                  style: TextStyle(color: getTextColor()),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              _infoCard("Humidity", "${weather.humidity}%"),
              _infoCard("Wind", "${weather.windSpeed} m/s"),
              _infoCard(
                "Feels",
                "${controller.convertTemp(weather.feelsLike).toStringAsFixed(1)}°",
              ),
            ],
          ),

          const SizedBox(height: 20),

          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "5-Day Forecast",
              style: TextStyle(
                color: getTextColor(),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 10),

          SizedBox(
            height: 130,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.forecastList.length,
              itemBuilder: (context, index) {
                final item = controller.forecastList[index];
                final temp = controller.convertTemp(item.temperature);

                return Container(
                  width: 100,
                  margin: const EdgeInsets.only(right: 10),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        item.date.split(" ")[0],
                        style: TextStyle(color: getTextColor()),
                      ),
                      Text(
                        controller.getWeatherIcon(item.condition),
                        style: const TextStyle(fontSize: 24),
                      ),
                      Text(
                        "${temp.toStringAsFixed(0)}°",
                        style: TextStyle(
                          color: getTextColor(),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(color: getTextColor()),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              style: TextStyle(
                color: getTextColor(),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _unitButton(String text, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? Colors.blue : Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}