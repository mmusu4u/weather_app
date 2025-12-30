import 'dart:convert';
import 'package:http/http.dart' as http;
import '../interfaces/HttpClientInterface.dart';
import '../interfaces/AuthProviderInterface.dart';
import '../interfaces/LoggerInterface.dart';
import '../interfaces/RetryPolicyInterface.dart';
import '../models/HttpRequest.dart';
import '../models/HttpMethod.dart';
import '../models/HttpResponse.dart';
import '../models/HttpException.dart';

class HttpClientImpl implements HttpClientInterface {
  final http.Client client;
  final AuthProvider? authProvider;
  final LoggerInterface? logger;
  final RetryPolicyInterface? retryPolicy;

  HttpClientImpl({
    http.Client? client,
    this.authProvider,
    this.logger,
    this.retryPolicy,
  }) : client = client ?? http.Client();

  Future<http.Response> _executeHttpRequest(HttpRequest request, Map<String, String> headers) async {
    final uri = Uri.parse(request.url);
    switch (request.method) {
      case HttpMethod.GET:
        return await client.get(uri, headers: headers);
      case HttpMethod.POST:
        return await client.post(uri,
            headers: headers,
            body: request.body != null ? jsonEncode(request.body) : null);
      case HttpMethod.PUT:
        return await client.put(uri,
            headers: headers,
            body: request.body != null ? jsonEncode(request.body) : null);
      case HttpMethod.DELETE:
        return await client.delete(uri, headers: headers);
      case HttpMethod.PATCH:
        return await client.patch(uri,
            headers: headers,
            body: request.body != null ? jsonEncode(request.body) : null);
      case HttpMethod.HEAD:
        return await client.head(uri, headers: headers);
      case HttpMethod.OPTIONS:
        final req = http.Request('OPTIONS', uri);
        req.headers.addAll(headers);
        final streamed = await req.send();
        return await http.Response.fromStream(streamed);
    }
  }

  @override
  Future<HttpResponse<T>> send<T>(
      HttpRequest request, T Function(dynamic json) fromJson) async {
        
    Future<HttpResponse<T>> attempt() async {
      final headers = <String, String>{'Content-Type': 'application/json'};
      if (request.headers != null) headers.addAll(request.headers!);

      if (request.requiresAuth && authProvider != null) {
        final token = await authProvider!.getToken();
        if (token != null) headers['Authorization'] = 'Bearer $token';
      }

      logger?.info('HTTP ${request.method.name} ${request.url}');

      final response = await _executeHttpRequest(request, headers);

      logger?.info('Response: ${response.statusCode} ${response.body}');

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decoded = response.body.isNotEmpty ? jsonDecode(response.body) : null;
        return HttpResponse<T>(data: fromJson(decoded), statusCode: response.statusCode);
      } else {
        throw HttpException(response.body, statusCode: response.statusCode);
      }
    }

    if (retryPolicy != null) {
      return await retryPolicy!.execute(attempt);
    } else {
      return await attempt();
    }
  }
}
