import '../../domain/entities/Weather.dart';


/// Interface for fetching weather data from remote API
abstract class WeatherRemoteDataSource {
  /// Fetch weather for a location given by latitude, longitude and number of days
  Future<Weather> fetchWeather({
    required double latitude,
    required double longitude,
    required int days,
  });
}
