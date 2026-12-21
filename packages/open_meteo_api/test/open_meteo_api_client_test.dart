import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:open_meteo_api/open_meteo_api.dart';
import 'package:test/test.dart';

class MockHttpClient extends Mock implements http.Client {}
class FakeUri extends Fake implements Uri {}

void main() {
  setUpAll(() {
    registerFallbackValue(FakeUri());
  });
  late MockHttpClient httpClient;
  late OpenMeteoApiClient apiClient;

  setUp(() {
    httpClient = MockHttpClient();
    apiClient = OpenMeteoApiClient(httpClient: httpClient);
  });

  group('locationSearch', () {
    test('returns Location when request succeeds', () async {
      when(() => httpClient.get(any())).thenAnswer(
        (_) async => http.Response(
          jsonEncode({
            'results': [
              {
                'id': 4887398,
                'name': 'Chicago',
                'latitude': 41.85003,
                'longitude': -87.65005,
              },
            ],
          }),
          200,
        ),
      );

      final location = await apiClient.locationSearch('Chicago');

      expect(location.name, 'Chicago');
      expect(location.id, 4887398);
      expect(location.latitude, 41.85003);
      expect(location.longitude, -87.65005);
    });
  });

  group('getWeather', () {
    test('returns Weather when request succeeds', () async {
      when(() => httpClient.get(any())).thenAnswer(
        (_) async => http.Response(
          jsonEncode({
            'current_weather': {
              'temperature': 15.3,
              'weathercode': 63,
            },
          }),
          200,
        ),
      );

      final weather = await apiClient.getWeather(
        latitude: 41.85003,
        longitude: -87.65005,
      );

      expect(weather.temperature, 15.3);
      expect(weather.weatherCode, 63);
    });
  });
}