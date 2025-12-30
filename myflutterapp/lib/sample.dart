// import 'package:http_client/http_client.dart';

// class SimpleAuthProvider implements AuthProvider {
//   @override
//   Future<String?> getToken() async => 'my_token_123';
// }

// void main2() async {
//   final client = HttpClientImpl(
//     authProvider: SimpleAuthProvider(),
//     logger: SimpleLogger(),
//     retryPolicy: ExponentialRetryPolicy(),
//   );

//   final request = HttpRequest(url: 'https://api.example.com/data');

//   try {
//     final response = await client.send<Map<String, dynamic>>(
//         request, (json) => json as Map<String, dynamic>);
//     print('Response: ${response.data}');
//   } catch (e) {
//     print('Error: $e');
//   }
// }
