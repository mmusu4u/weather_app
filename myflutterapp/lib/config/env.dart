class Env {
  static const String env =
      String.fromEnvironment('ENV', defaultValue: 'vec');

  static const String weatherBaseUrl =
      String.fromEnvironment('WEATHER_BASE_URL');

  static const String weatherApiKey =
      String.fromEnvironment('WEATHER_API_KEY');
}
