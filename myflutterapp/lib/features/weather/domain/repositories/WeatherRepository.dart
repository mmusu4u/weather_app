import '../entities/Weather.dart';

/// Abstract repository for weather data
// abstract class WeatherRepository {
//   /// Get weather for a location specified by latitude, longitude and number of days
//   Future<Weather> getWeather({
//     required double latitude,
//     required double longitude,
//     required int days,
//   });
// }

abstract class WeatherRepository
{
  Future<List<Item>> getWeather({
    required double latitude,
    required double longitude,
    required int days,
  });
}
