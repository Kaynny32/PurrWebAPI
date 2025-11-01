import 'dart:io';

import 'package:dio/dio.dart';
import '../models/weather_model.dart';

class WeatherService {
  final Dio _dio;
  static const String _apiKey = '9ffd38391f5f4215b1093858250111';
  static const String _baseUrl = 'http://api.weatherapi.com/v1';

  WeatherService() : _dio = Dio(BaseOptions(
    baseUrl: _baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  )) {
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }

  Future<WeatherData> getWeather(String city) async {
    try {
      final response = await _dio.get(
        '/current.json',
        queryParameters: {
          'key': _apiKey,
          'q': city,
          'aqi': 'no',
          'lang': 'ru',
        },
      );

      if (response.statusCode == 200) {
        return WeatherData.fromJson(response.data);
      } else {
        throw Exception('Ошибка API: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Неизвестная ошибка: $e');
    }
  }

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Таймаут соединения. Проверьте интернет-соединение.';
      
      case DioExceptionType.badResponse:
        if (e.response?.statusCode == 400) {
          return 'Неверный запрос. Проверьте название города.';
        } else if (e.response?.statusCode == 401) {
          return 'Неверный API ключ.';
        } else if (e.response?.statusCode == 403) {
          return 'Доступ запрещен.';
        } else if (e.response?.statusCode == 404) {
          return 'Город не найден.';
        } else {
          return 'Ошибка сервера: ${e.response?.statusCode}';
        }
      
      case DioExceptionType.cancel:
        return 'Запрос отменен.';
      
      case DioExceptionType.unknown:
        if (e.error is SocketException) {
          return 'Нет интернет-соединения.';
        }
        return 'Неизвестная ошибка: ${e.message}';
      
      default:
        return 'Ошибка сети: ${e.message}';
    }
  }
}