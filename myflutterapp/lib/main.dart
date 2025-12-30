import 'package:flutter/material.dart';
import 'package:http_client/http_client.dart' show HttpClientImpl;

import 'package:provider/provider.dart';

import 'features/weather/presentation/pages/WeatherView.dart';
import 'features/weather/presentation/viewmodels/WeatherViewModel.dart';
import 'features/weather/domain/usecases/UseCaseGetWeatherImpl.dart' show UseCaseGetWeatherImpl;
import 'features/weather/domain/repositories/WeatherRepositoryImpl.dart' show WeatherRepositoryImpl;
import 'features/weather/data/datasources/WeatherRemoteDataSourceImpl.dart' show WeatherRemoteDataSourceImpl;

void main() {
  // Initialize dependencies
  final httpClient = HttpClientImpl();
  final remoteDataSource = WeatherRemoteDataSourceImpl(client: httpClient);
  final repository = WeatherRepositoryImpl(remoteDataSource: remoteDataSource);
  final useCase = UseCaseGetWeatherImpl(repository: repository);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<WeatherViewModel>(
          create: (_) => WeatherViewModel(useCase: useCase),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 127, 183, 58)),
      ),
      home: const WeatherView(), // Your WeatherView will now have access to ViewModel
    );
  }
}
