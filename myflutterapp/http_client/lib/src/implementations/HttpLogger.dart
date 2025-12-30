import '../interfaces/LoggerInterface.dart';

class HttpLogger implements LoggerInterface {
  @override
  void info(String message) => print('[INFO] $message');
  @override
  void warning(String message) => print('[WARN] $message');
  @override
  void error(String message) => print('[ERROR] $message');
}
