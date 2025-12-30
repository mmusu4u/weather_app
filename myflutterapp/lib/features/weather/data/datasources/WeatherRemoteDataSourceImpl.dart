import 'WeatherRemoteDataSource.dart';
import 'HttpRequestWeather.dart';
import '../../domain/entities/Weather.dart';
import 'package:http_client/http_client.dart';

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final HttpClientInterface client;

  WeatherRemoteDataSourceImpl({required this.client});

  @override
  Future<Weather> fetchWeather({
    required double latitude,
    required double longitude,
    required int days,
  }) async {
    // Create a weather-specific HTTP request
    final request = HttpRequestWeather(
      latitude: latitude,
      longitude: longitude,
      days: days,
    );

    // Send request via generic HttpClient
    final response = await client.send<Map<String, dynamic>>(
      request,
      (json) => json as Map<String, dynamic>,
    );

    // Map response to Weather entity
    return Weather.fromJson(response.data);
  }
}
