class WeatherData {
  final String city;
  final String country;
  final double temperature;
  final String condition;
  final String icon;
  final double humidity;
  final double windSpeed;
  final double pressure;
  final DateTime lastUpdated;

  WeatherData({
    required this.city,
    required this.country,
    required this.temperature,
    required this.condition,
    required this.icon,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.lastUpdated,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    return WeatherData(
      city: json['location']['name'],
      country: json['location']['country'],
      temperature: json['current']['temp_c'].toDouble(),
      condition: json['current']['condition']['text'],
      icon: json['current']['condition']['icon'],
      humidity: json['current']['humidity'].toDouble(),
      windSpeed: json['current']['wind_kph'].toDouble(),
      pressure: json['current']['pressure_mb'].toDouble(),
      lastUpdated: DateTime.parse(json['current']['last_updated']),
    );
  }

  WeatherData copyWith({
    String? city,
    String? country,
    double? temperature,
    String? condition,
    String? icon,
    double? humidity,
    double? windSpeed,
    double? pressure,
    DateTime? lastUpdated,
  }) {
    return WeatherData(
      city: city ?? this.city,
      country: country ?? this.country,
      temperature: temperature ?? this.temperature,
      condition: condition ?? this.condition,
      icon: icon ?? this.icon,
      humidity: humidity ?? this.humidity,
      windSpeed: windSpeed ?? this.windSpeed,
      pressure: pressure ?? this.pressure,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}