abstract class RetryPolicyInterface {
  Future<T> execute<T>(Future<T> Function() action);
}

