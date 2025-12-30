
// import 'package:flutter/material.dart';

// class WeatherView extends StatelessWidget {
//   const WeatherView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Current Weather'), // Top title
//         backgroundColor: Theme.of(context).colorScheme.primary,
//         centerTitle: true, // Optional: center the title
//       ),
//       body: const Center(
//         child: Text('Weather content will appear here'), // Placeholder body
//       ),
//     );
//   }
// }


// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import '../viewmodels/WeatherViewModel.dart';
import '../viewmodels/IWeatherViewModel.dart';
import 'package:provider/provider.dart';

// import '../../domain/entities/weather.dart';

class WeatherView extends StatelessWidget {
  const WeatherView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<WeatherViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Current Weather'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
      ),
      body: Center(
        child: switch (viewModel.state) {
          WeatherState.loading => const CircularProgressIndicator(),
          WeatherState.error => Text('Error: ${viewModel.errorMessage}'),
          WeatherState.success => ListView.builder(
              itemCount: viewModel.items.length,
              itemBuilder: (context, index) {
                final item = viewModel.items[index];
                final mainWeather = item.weather.isNotEmpty
                    ? item.weather.first.main
                    : 'N/A';
                final description = item.weather.isNotEmpty
                    ? item.weather.first.description
                    : '';

                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 8.0),
                  child: ListTile(
                    title: Text(mainWeather),
                    subtitle: Text(description),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('${item.main.temp}°C'),
                        Text(item.dtTxt),
                      ],
                    ),
                  ),
                );
              }),
          _ => ElevatedButton(
              onPressed: () {
                viewModel.fetchWeather(
                );
              },
              child: const Text('Fetch Weather')),
        },
      ),
    );
  }
}
