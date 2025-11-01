import 'package:flutter/material.dart';
import '../models/weather_model.dart';

class WeatherCard extends StatelessWidget {
  final WeatherData weather;

  const WeatherCard({
    super.key,
    required this.weather,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Город и страна
              Text(
                '${weather.city}, ${weather.country}',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[800],
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 24),
              
              // Температура и иконка
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.network(
                    'https:${weather.icon}',
                    width: 80,
                    height: 80,
                    errorBuilder: (context, error, stackTrace) => 
                        const Icon(Icons.cloud, size: 64, color: Colors.blue),
                  ),
                  const SizedBox(width: 16),
                  Text(
                    '${weather.temperature.round()}°C',
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w300),
                  ),
                ],
              ),
              
              const SizedBox(height: 16),
              
              // Описание погоды
              Text(
                weather.condition,
                style: TextStyle(fontSize: 18, color: Colors.grey[700]),
              ),
              
              const SizedBox(height: 32),
              
              // Дополнительная информация
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildWeatherInfo('Влажность', '${weather.humidity.round()}%', Icons.water_drop),
                  _buildWeatherInfo('Ветер', '${weather.windSpeed.round()} км/ч', Icons.air),
                  _buildWeatherInfo('Давление', '${weather.pressure.round()} hPa', Icons.speed),
                ],
              ),
              
              const SizedBox(height: 24),
              
              // Время обновления
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.access_time, size: 16, color: Colors.grey),
                  const SizedBox(width: 8),
                  Text(
                    'Обновлено: ${_formatTime(weather.lastUpdated)}',
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherInfo(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 32, color: Colors.blue),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  String _formatTime(DateTime time) {
    return '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  }
}