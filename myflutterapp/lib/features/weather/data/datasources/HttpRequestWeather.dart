import 'package:http_client/http_client.dart';
import '../../../../config/app_config.dart' as app_config;

class HttpRequestWeather extends HttpRequest {
  HttpRequestWeather({
    required double latitude,
    required double longitude,
    required int days,
  }) : super(
          url: Uri.parse(app_config.AppConfig.current.baseUrl)
              .replace(
                path: '/data/2.5/forecast',
                queryParameters: {
                  'lat': latitude.toString(),
                  'lon': longitude.toString(),
                  'cnt': (days * 8).toString(),
                  'units': 'metric',
                  'appid': app_config.AppConfig.current.apiKey,
                },
              )
              .toString(),
        );

  @override
  HttpMethod get method => HttpMethod.GET;

  @override
  bool get requiresAuth => false;
}
