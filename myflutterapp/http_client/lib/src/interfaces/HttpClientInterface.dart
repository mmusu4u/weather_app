import '../models/HttpRequest.dart';
import '../models/HttpResponse.dart';

abstract class HttpClientInterface {
  Future<HttpResponse<T>> send<T>(
      HttpRequest request, T Function(dynamic json) fromJson);
}
