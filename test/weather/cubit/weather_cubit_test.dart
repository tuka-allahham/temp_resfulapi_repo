import 'dart:io';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_weather/weather/weather.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:weather_repository/weather_repository.dart' as repository;

class MockWeatherRepository extends Mock
    implements repository.WeatherRepository {}

void main() {
  late MockWeatherRepository weatherRepository;
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp();

    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: HydratedStorageDirectory(tempDir.path),
    );

    weatherRepository = MockWeatherRepository();
  });

  blocTest<WeatherCubit, WeatherState>(
    'emits loading and success when weather is fetched',
    setUp: () {
      when(() => weatherRepository.getWeather('London')).thenAnswer(
        (_) async => const repository.Weather(
          temperature: 20,
          location: 'London',
          condition: repository.WeatherCondition.clear,
        ),
      );
    },
    build: () => WeatherCubit(weatherRepository),
    act: (cubit) => cubit.fetchWeather('London'),
    expect: () => [
      isA<WeatherState>().having(
        (state) => state.status,
        'status',
        WeatherStatus.loading,
      ),
      isA<WeatherState>()
          .having(
            (state) => state.status,
            'status',
            WeatherStatus.success,
          )
          .having(
            (state) => state.weather.location,
            'location',
            'London',
          )
          .having(
            (state) => state.weather.temperature.value,
            'temperature',
            20,
          ),
    ],
  );
  blocTest<WeatherCubit, WeatherState>(
    'emits loading and failure when fetching weather fails',
    setUp: () {
      when(() => weatherRepository.getWeather('London')).thenThrow(
        Exception('Failed to fetch weather'),
      );
    },
    build: () => WeatherCubit(weatherRepository),
    act: (cubit) => cubit.fetchWeather('London'),
    expect: () => [
      isA<WeatherState>().having(
        (state) => state.status,
        'status',
        WeatherStatus.loading,
      ),
      isA<WeatherState>()
          .having(
            (state) => state.status,
            'status',
            WeatherStatus.failure,
          )
          .having(
            (state) => state.hasError,
            'hasError',
            true,
          ),
    ],
  );
  blocTest<WeatherCubit, WeatherState>(
    'toggles temperature units from Celsius to Fahrenheit',
    build: () => WeatherCubit(weatherRepository),
    seed: () => WeatherState(
      status: WeatherStatus.success,
      temperatureUnits: TemperatureUnits.celsius,
      weather: Weather(
        condition: repository.WeatherCondition.clear,
        lastUpdated: DateTime(2026),
        location: 'London',
        temperature: const Temperature(value: 20),
      ),
    ),
    act: (cubit) => cubit.toggleUnits(),
    expect: () => [
      isA<WeatherState>()
          .having(
            (state) => state.temperatureUnits,
            'temperatureUnits',
            TemperatureUnits.fahrenheit,
          )
          .having(
            (state) => state.weather.temperature.value,
            'temperature',
            68,
          ),
    ],
  );
}