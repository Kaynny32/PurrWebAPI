import 'dart:async';

import 'package:flutter/foundation.dart';
import '../services/weather_service.dart';
import '../models/weather_model.dart';

enum WeatherState {
  initial,
  loading,
  loaded,
  error,
}

class WeatherProvider with ChangeNotifier {
  final WeatherService _weatherService;
  
  WeatherData? _weatherData;
  WeatherState _state = WeatherState.initial;
  String _error = '';
  String _currentCity = 'Omsk';
  Timer? _autoRefreshTimer;

  WeatherProvider(this._weatherService) {
    loadWeather(_currentCity);
    _startAutoRefresh();
  }

  WeatherData? get weatherData => _weatherData;
  WeatherState get state => _state;
  String get error => _error;
  String get currentCity => _currentCity;
  bool get isLoading => _state == WeatherState.loading;

  Future<void> loadWeather(String city) async {
    if (_state == WeatherState.loading) return;
    
    _setState(WeatherState.loading);
    _error = '';

    try {
      final weather = await _weatherService.getWeather(city);
      _weatherData = weather;
      _currentCity = city;
      _setState(WeatherState.loaded);
      _saveLastCity(city);
    } catch (e) {
      _error = e.toString();
      _setState(WeatherState.error);
    }
  }

  // Обновление текущей погоды
  Future<void> refreshWeather() async {
    await loadWeather(_currentCity);
  }

  // Автообновление каждый час
  void _startAutoRefresh() {
    _autoRefreshTimer?.cancel();
    _autoRefreshTimer = Timer.periodic(const Duration(hours: 1), (timer) {
      if (_state != WeatherState.loading) {
        refreshWeather();
      }
    });
  }

  // Сохранение последнего города
  void _saveLastCity(String city) async {
    // Можно реализовать с shared_preferences
    // final prefs = await SharedPreferences.getInstance();
    // await prefs.setString('lastCity', city);
  }

  // Загрузка последнего города
  void _loadLastCity() async {
    // final prefs = await SharedPreferences.getInstance();
    // final lastCity = prefs.getString('lastCity');
    // if (lastCity != null && lastCity != 'Omsk') {
    //   _currentCity = lastCity;
    //   loadWeather(lastCity);
    // }
  }

  // Установка состояния и уведомление слушателей
  void _setState(WeatherState newState) {
    _state = newState;
    notifyListeners();
  }

  @override
  void dispose() {
    _autoRefreshTimer?.cancel();
    super.dispose();
  }
}