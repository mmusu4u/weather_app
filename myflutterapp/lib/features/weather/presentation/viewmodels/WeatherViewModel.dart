import 'package:flutter/material.dart';
import '../../domain/entities/Weather.dart';
import '../../domain/usecases/UseCaseGetWeather.dart';
import 'IWeatherViewModel.dart';


class WeatherViewModel extends ChangeNotifier implements IWeatherViewModel {
  final UseCaseGetWeather useCase;

  WeatherViewModel({required this.useCase});

  // Private state
  WeatherState _state = WeatherState.idle;
  WeatherState get state => _state;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<Item> _items = [];
  List<Item> get items => _items;

  @override
  Future<void> fetchWeather() async {
    _state = WeatherState.loading;
    notifyListeners();

    try {
      final result = await useCase.execute(
        latitude: 55.9,
        longitude: 26.9,
        days: 5,
      );
      _items = result;
      _state = WeatherState.success;
    } catch (e) {
      _errorMessage = e.toString();
      _state = WeatherState.error;
    }

    notifyListeners();
  }
}
