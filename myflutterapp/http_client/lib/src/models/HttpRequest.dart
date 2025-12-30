import 'HttpMethod.dart';

abstract class HttpRequest {
  final String url;
  final Map<String, String>? headers;
  final dynamic body;

  HttpRequest({required this.url, this.headers, this.body});

  /// HTTP method for the request. Override in concrete request if needed.
  HttpMethod get method => HttpMethod.POST;

  /// Indicates if this request requires authentication
  bool get requiresAuth => false;
}
