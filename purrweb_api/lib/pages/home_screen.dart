import 'package:flutter/material.dart' hide ErrorWidget;
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/weather_card.dart';
import '../widgets/search_field.dart';
import '../widgets/error_widget.dart';
import '../widgets/loading_widget.dart';

class HomeScreen extends StatelessWidget {
  final TextEditingController _searchController = TextEditingController();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Погода'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              final provider = Provider.of<WeatherProvider>(context, listen: false);
              provider.refreshWeather();
            },
            tooltip: 'Обновить',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Поле поиска
            _buildSearchField(context),
            
            const SizedBox(height: 20),
            
            // Контент в зависимости от состояния
            Expanded(
              child: Consumer<WeatherProvider>(
                builder: (context, provider, child) {
                  switch (provider.state) {
                    case WeatherState.initial:
                    case WeatherState.loading:
                      return const LoadingWidget();
                    
                    case WeatherState.error:
                      return ErrorWidget(
                        message: provider.error,
                        onRetry: () => provider.refreshWeather(),
                      );
                    
                    case WeatherState.loaded:
                      return WeatherCard(weather: provider.weatherData!);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return Consumer<WeatherProvider>(
      builder: (context, provider, child) {
        return SearchField(
          controller: _searchController,
          onSearch: (city) {
            if (city.trim().isNotEmpty) {
              provider.loadWeather(city.trim());
              _searchController.clear();
              FocusManager.instance.primaryFocus?.unfocus();
            }
          },
          isLoading: provider.isLoading,
        );
      },
    );
  }
}