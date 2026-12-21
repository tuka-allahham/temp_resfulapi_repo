import 'package:test/test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:open_meteo_api/open_meteo_api.dart' as api;
import 'package:weather_repository/weather_repository.dart';

class MockOpenMeteoApiClient extends Mock implements api.OpenMeteoApiClient {}

void main() {
  late MockOpenMeteoApiClient apiClient;
  late WeatherRepository weatherRepository;

  setUp(() {
    apiClient = MockOpenMeteoApiClient();
    weatherRepository = WeatherRepository(
      weatherApiClient: apiClient,
    );
  });

  test('returns weather for the requested city', () async {
    when(() => apiClient.locationSearch('London')).thenAnswer(
      (_) async => const api.Location(
        id: 1,
        name: 'London',
        latitude: 51.5072,
        longitude: -0.1276,
      ),
    );

    when(
      () => apiClient.getWeather(
        latitude: 51.5072,
        longitude: -0.1276,
      ),
    ).thenAnswer(
      (_) async => const api.Weather(
        temperature: 20,
        weatherCode: 0,
      ),
    );

    final weather = await weatherRepository.getWeather('London');

    expect(weather.location, 'London');
    expect(weather.temperature, 20);
    expect(weather.condition, WeatherCondition.clear);

    verify(() => apiClient.locationSearch('London')).called(1);
    verify(
      () => apiClient.getWeather(
        latitude: 51.5072,
        longitude: -0.1276,
      ),
    ).called(1);
  });
}