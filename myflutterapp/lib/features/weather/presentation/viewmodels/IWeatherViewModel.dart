import '../../domain/entities/Weather.dart';

abstract class IWeatherViewModel {
  /// Current state of the view
  WeatherState get state;

  /// Current list of forecast items
  List<Item> get items;

  /// Error message if any
  String? get errorMessage;

  /// Fetch weather for the given location and number of days
  Future<void> fetchWeather();
}

/// UI State enum
enum WeatherState { idle, loading, success, error }
