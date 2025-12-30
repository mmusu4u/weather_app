
import '../entities/Weather.dart';

abstract class UseCaseGetWeather{
  /// Returns a list of forecast items for the given location and number of days
  Future<List<Item>> execute({
    required double latitude,
    required double longitude,
    required int days,
  });
}
