import 'env.dart';

enum AppEnvironment { vec, ptest, pro }

class AppConfig {
  final String baseUrl;
  final String apiKey;

  const AppConfig({
    required this.baseUrl,
    required this.apiKey,
  });

  static AppConfig get current {
    switch (Env.env) {
      case 'ptest':
        return AppConfig(
          baseUrl: Env.weatherBaseUrl,
          apiKey: Env.weatherApiKey,
        );
      case 'pro':
        return AppConfig(
          baseUrl: Env.weatherBaseUrl,
          apiKey: Env.weatherApiKey,
        );
      case 'vec':
      default:
        return AppConfig(
          baseUrl: Env.weatherBaseUrl,
          apiKey: Env.weatherApiKey,
        );
    }
  }
}
