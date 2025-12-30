/// Weather API root response
class Weather {
  final String cod;
  final int message;
  final int cnt;
  final List<Item> list;
  final City city;

  Weather({
    required this.cod,
    required this.message,
    required this.cnt,
    required this.list,
    required this.city,
  });

  factory Weather.fromJson(Map<String, dynamic> json) => Weather(
        cod: json['cod'] as String,
        message: json['message'] as int,
        cnt: json['cnt'] as int,
        list: (json['list'] as List)
            .map((e) => Item.fromJson(e))
            .toList(),
        city: City.fromJson(json['city']),
      );
}

/// City
class City {
  final int id;
  final String name;
  final Coord coord;
  final String country;
  final int population;
  final int timezone;
  final int sunrise;
  final int sunset;

  City({
    required this.id,
    required this.name,
    required this.coord,
    required this.country,
    required this.population,
    required this.timezone,
    required this.sunrise,
    required this.sunset,
  });

  factory City.fromJson(Map<String, dynamic> json) => City(
        id: json['id'],
        name: json['name'],
        coord: Coord.fromJson(json['coord']),
        country: json['country'],
        population: json['population'],
        timezone: json['timezone'],
        sunrise: json['sunrise'],
        sunset: json['sunset'],
      );
}

/// Coordinates
class Coord {
  final double lat;
  final double lon;

  Coord({required this.lat, required this.lon});

  factory Coord.fromJson(Map<String, dynamic> json) => Coord(
        lat: (json['lat'] as num).toDouble(),
        lon: (json['lon'] as num).toDouble(),
      );
}

/// Forecast Item
class Item {
  final int dt;
  final Main main;
  final List<WeatherCondition> weather;
  final Clouds clouds;
  final Wind wind;
  final int? visibility;
  final double pop;
  final Rain? rain;
  final Snow? snow;
  final Sys sys;
  final String dtTxt;

  Item({
    required this.dt,
    required this.main,
    required this.weather,
    required this.clouds,
    required this.wind,
    this.visibility,
    required this.pop,
    this.rain,
    this.snow,
    required this.sys,
    required this.dtTxt,
  });

  factory Item.fromJson(Map<String, dynamic> json) => Item(
        dt: json['dt'],
        main: Main.fromJson(json['main']),
        weather: (json['weather'] as List)
            .map((e) => WeatherCondition.fromJson(e))
            .toList(),
        clouds: Clouds.fromJson(json['clouds']),
        wind: Wind.fromJson(json['wind']),
        visibility: json['visibility'],
        pop: (json['pop'] as num).toDouble(),
        rain: json['rain'] != null ? Rain.fromJson(json['rain']) : null,
        snow: json['snow'] != null ? Snow.fromJson(json['snow']) : null,
        sys: Sys.fromJson(json['sys']),
        dtTxt: json['dt_txt'],
      );
}

/// Weather condition
class WeatherCondition {
  final int id;
  final String main;
  final String description;
  final String icon;

  WeatherCondition({
    required this.id,
    required this.main,
    required this.description,
    required this.icon,
  });

  factory WeatherCondition.fromJson(Map<String, dynamic> json) =>
      WeatherCondition(
        id: json['id'],
        main: json['main'],
        description: json['description'],
        icon: json['icon'],
      );
}

/// Main weather metrics
class Main {
  final double temp;
  final double feelsLike;
  final double tempMin;
  final double tempMax;
  final int pressure;
  final int seaLevel;
  final int grndLevel;
  final int humidity;
  final double tempKf;

  Main({
    required this.temp,
    required this.feelsLike,
    required this.tempMin,
    required this.tempMax,
    required this.pressure,
    required this.seaLevel,
    required this.grndLevel,
    required this.humidity,
    required this.tempKf,
  });

  factory Main.fromJson(Map<String, dynamic> json) => Main(
        temp: (json['temp'] as num).toDouble(),
        feelsLike: (json['feels_like'] as num).toDouble(),
        tempMin: (json['temp_min'] as num).toDouble(),
        tempMax: (json['temp_max'] as num).toDouble(),
        pressure: json['pressure'],
        seaLevel: json['sea_level'],
        grndLevel: json['grnd_level'],
        humidity: json['humidity'],
        tempKf: (json['temp_kf'] as num).toDouble(),
      );
}

/// Clouds
class Clouds {
  final int all;

  Clouds({required this.all});

  factory Clouds.fromJson(Map<String, dynamic> json) =>
      Clouds(all: json['all']);
}

/// Wind
class Wind {
  final double speed;
  final int deg;
  final double? gust;

  Wind({
    required this.speed,
    required this.deg,
    this.gust,
  });

  factory Wind.fromJson(Map<String, dynamic> json) => Wind(
        speed: (json['speed'] as num).toDouble(),
        deg: json['deg'],
        gust: json['gust'] != null ? (json['gust'] as num).toDouble() : null,
      );
}

/// Rain volume
class Rain {
  final double the3H;

  Rain({required this.the3H});

  factory Rain.fromJson(Map<String, dynamic> json) =>
      Rain(the3H: (json['3h'] as num).toDouble());
}

/// Snow volume
class Snow {
  final double the3H;

  Snow({required this.the3H});

  factory Snow.fromJson(Map<String, dynamic> json) =>
      Snow(the3H: (json['3h'] as num).toDouble());
}

/// Sys
class Sys {
  final String pod;

  Sys({required this.pod});

  factory Sys.fromJson(Map<String, dynamic> json) => Sys(pod: json['pod']);
}
