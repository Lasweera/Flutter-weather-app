class ForecastModel {
  final String date;
  final double temperature;
  final String condition;
  final String icon;

  ForecastModel({
    required this.date,
    required this.temperature,
    required this.condition,
    required this.icon,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    return ForecastModel(
      date: json['dt_txt'],
      temperature: json['main']['temp'].toDouble(),
      condition: json['weather'][0]['description'],
      icon: json['weather'][0]['icon'],
    );
  }
}