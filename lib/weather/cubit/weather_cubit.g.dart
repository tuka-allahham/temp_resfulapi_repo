// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_cubit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeatherState _$WeatherStateFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'WeatherState',
      json,
      ($checkedConvert) {
        final val = WeatherState(
          status: $checkedConvert(
            'status',
            (v) => $enumDecodeNullable(_$WeatherStatusEnumMap, v) ?? .initial,
          ),
          temperatureUnits: $checkedConvert(
            'temperature_units',
            (v) =>
                $enumDecodeNullable(_$TemperatureUnitsEnumMap, v) ?? .celsius,
          ),
          hasError: $checkedConvert('has_error', (v) => v as bool? ?? false),
          weather: $checkedConvert(
            'weather',
            (v) =>
                v == null ? null : Weather.fromJson(v as Map<String, dynamic>),
          ),
        );
        return val;
      },
      fieldKeyMap: const {
        'temperatureUnits': 'temperature_units',
        'hasError': 'has_error',
      },
    );

Map<String, dynamic> _$WeatherStateToJson(
  WeatherState instance,
) => <String, dynamic>{
  'status': _$WeatherStatusEnumMap[instance.status]!,
  'weather': instance.weather.toJson(),
  'temperature_units': _$TemperatureUnitsEnumMap[instance.temperatureUnits]!,
  'has_error': instance.hasError,
};

const _$WeatherStatusEnumMap = {
  WeatherStatus.initial: 'initial',
  WeatherStatus.loading: 'loading',
  WeatherStatus.success: 'success',
  WeatherStatus.failure: 'failure',
};

const _$TemperatureUnitsEnumMap = {
  TemperatureUnits.fahrenheit: 'fahrenheit',
  TemperatureUnits.celsius: 'celsius',
};
