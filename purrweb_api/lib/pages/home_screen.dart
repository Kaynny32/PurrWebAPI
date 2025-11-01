import 'package:flutter/material.dart' hide ErrorWidget;
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/weather_card.dart';
import '../widgets/error_widget.dart';
import '../widgets/loading_widget.dart';

class HomeScreen extends StatelessWidget {
  final TextEditingController _searchController = TextEditingController();

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: Column(
          
          children: [
            Align(
              alignment: AlignmentGeometry.topCenter,
              child: SizedBox(
                width: 300,
                height: 75,
                child: _buildSearchField(context)
              ),
            ),

            Align(
              alignment: AlignmentGeometry.center,
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.85,              
                child: Consumer<WeatherProvider>(
                  builder: (context, provider, child) {
                    switch (provider.state) {
                      case WeatherState.initial:
                      case WeatherState.loading:
                        return LoadingWidget();
                      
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
            ),
          ],
        )      
      ),

      floatingActionButton: FloatingActionButton(
        onPressed:(){
          final provider = Provider.of<WeatherProvider>(context, listen: false);
          provider.refreshWeather();
        }, 
        backgroundColor: Colors.grey, 
        child: Icon(Icons.autorenew_sharp, color: Colors.white,),
      ),
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return Consumer<WeatherProvider>(
      builder: (context, provider, child) {
        return TextField(
          style: TextStyle(color: Colors.white),
          controller: _searchController,
          decoration: InputDecoration(
            
            hintText: 'Введите город...',
            hintStyle: TextStyle(color: Colors.white),
            border: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
            ),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.blue, width: 2),
            ),
            suffixIcon: provider.isLoading
                ? const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    ),
                  )
                : IconButton(
                    icon: Icon(Icons.search, color: Colors.white,),
                    onPressed: () {
                      if (_searchController.text.trim().isNotEmpty) {
                        provider.loadWeather(_searchController.text.trim());
                        _searchController.clear();
                        FocusManager.instance.primaryFocus?.unfocus();
                      }
                    },
                  ),
          ),
          onSubmitted: (city) {
            if (city.trim().isNotEmpty) {
              provider.loadWeather(city.trim());
              _searchController.clear();
              FocusManager.instance.primaryFocus?.unfocus();
            }
          },
        );
      },
    );
  }
}