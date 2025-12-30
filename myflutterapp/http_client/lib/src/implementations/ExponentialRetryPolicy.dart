import '../interfaces/RetryPolicyInterface.dart';
import 'dart:async';

class ExponentialRetryPolicy implements RetryPolicyInterface {
  final int maxRetries;
  final Duration baseDelay;

  ExponentialRetryPolicy({this.maxRetries = 3, this.baseDelay = const Duration(seconds: 1)});

  @override
  Future<T> execute<T>(Future<T> Function() action) async {
    int attempt = 0;
    while (true) {
      try {
        return await action();
      } catch (e) {
        attempt++;
        if (attempt > maxRetries) rethrow;
        await Future.delayed(baseDelay * attempt);
      }
    }
  }
}
