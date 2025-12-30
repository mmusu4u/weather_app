import '../entities/Weather.dart';
import 'WeatherRepository.dart';
import '../../data/datasources/WeatherRemoteDataSource.dart';



class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;

  WeatherRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Item>> getWeather({
    required double latitude,
    required double longitude,
    required int days,
  }) async {
    // Fetch full Weather data from remote data source
    final weatherData = await remoteDataSource.fetchWeather(
      latitude: latitude,
      longitude: longitude,
      days: days,
    );

    // Return only the list of forecast items
    return weatherData.list;
  }
}
