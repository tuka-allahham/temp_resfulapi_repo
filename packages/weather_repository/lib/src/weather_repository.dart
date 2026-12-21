
import 'package:open_meteo_api/open_meteo_api.dart' hide Weather;
// ignore: unused_import
import 'models/weather.dart';

class WeatherRepository {
  WeatherRepository({OpenMeteoApiClient? weatherApiClient})
    : _weatherApiClient = weatherApiClient ?? OpenMeteoApiClient();

  final OpenMeteoApiClient _weatherApiClient;

  Future<Weather> getWeather(String city) async {
    final location = await _weatherApiClient.locationSearch(city);
    final weather = await _weatherApiClient.getWeather(
      latitude: location.latitude,
      longitude: location.longitude,
    );
    return Weather(
      temperature: weather.temperature,
      location: location.name,
      condition: weather.weatherCode.toInt().toCondition,
    );
  }

  void dispose() => _weatherApiClient.close();
}

extension on int {
  // ignore: unused_element
  WeatherCondition get toCondition => switch (this) {
    0 => .clear,
    1 || 2 || 3 || 45 || 48 => .cloudy,
    51 ||
    53 ||
    55 ||
    56 ||
    57 ||
    61 ||
    63 ||
    65 ||
    66 ||
    67 ||
    80 ||
    81 ||
    82 ||
    95 ||
    96 ||
    99 => .rainy,
    71 || 73 || 75 || 77 || 85 || 86 => .snowy,
    _ => .unknown,
  };
}