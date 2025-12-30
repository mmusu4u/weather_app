import 'UseCaseGetWeather.dart';
import '../repositories/WeatherRepository.dart';
import '../entities/Weather.dart';

class  UseCaseGetWeatherImpl implements UseCaseGetWeather {
  final WeatherRepository repository;

   UseCaseGetWeatherImpl({required this.repository});

  @override
  Future<List<Item>> execute({
    required double latitude,
    required double longitude,
    required int days,
  }) async {
    // Delegate to repository and return only the list of items
    return await repository.getWeather(
      latitude: latitude,
      longitude: longitude,
      days: days,
    );
  }
}
