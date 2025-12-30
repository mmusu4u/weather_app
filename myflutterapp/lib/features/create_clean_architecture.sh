#!/bin/bash

# Feature name
FEATURE="weather"

# Base directories
BASE_DIR="lib/features/$FEATURE"
DATA_DIR="$BASE_DIR/data"
DATASOURCE_DIR="$DATA_DIR/datasources"
REPOSITORY_DIR="$DATA_DIR/repositories"
DOMAIN_DIR="$BASE_DIR/domain"
ENTITY_DIR="$DOMAIN_DIR/entities"
REPO_INTERFACE_DIR="$DOMAIN_DIR/repositories"
USECASE_DIR="$DOMAIN_DIR/usecases"
PRESENTATION_DIR="$BASE_DIR/presentation"
PAGES_DIR="$PRESENTATION_DIR/pages"
VIEWMODEL_DIR="$PRESENTATION_DIR/viewmodels"
WIDGETS_DIR="$PRESENTATION_DIR/widgets"

# Create directories
mkdir -p $DATASOURCE_DIR
mkdir -p $REPOSITORY_DIR
mkdir -p $ENTITY_DIR
mkdir -p $REPO_INTERFACE_DIR
mkdir -p $USECASE_DIR
mkdir -p $PAGES_DIR
mkdir -p $VIEWMODEL_DIR
mkdir -p $WIDGETS_DIR

echo "Directories created."

# Create empty files

# Domain
touch $ENTITY_DIR/weather.dart
touch $REPO_INTERFACE_DIR/weather_repository.dart
touch $USECASE_DIR/get_current_weather.dart

# Data
touch $DATASOURCE_DIR/weather_remote_data_source.dart
touch $DATASOURCE_DIR/weather_remote_data_source_impl.dart
touch $REPOSITORY_DIR/weather_repository_impl.dart

# Presentation
touch $PAGES_DIR/weather_page.dart
touch $VIEWMODEL_DIR/weather_viewmodel.dart

# Optional widgets folder
touch $WIDGETS_DIR/.gitkeep

echo "Empty files created."

# Add boilerplate interfaces for repository and data source
cat > $REPO_INTERFACE_DIR/weather_repository.dart <<EOL
import '../entities/weather.dart';

abstract class WeatherRepository {
  Future<Weather> getWeather(String city);
}
EOL

cat > $DATASOURCE_DIR/weather_remote_data_source.dart <<EOL
import '../../domain/entities/weather.dart';

abstract class WeatherRemoteDataSource {
  Future<Weather> fetchWeather(String city);
}
EOL

echo "Interfaces created in weather_repository.dart and weather_remote_data_source.dart"

echo "Clean Architecture skeleton created for feature '$FEATURE'."
