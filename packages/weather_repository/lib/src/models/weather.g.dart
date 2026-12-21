// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Weather _$WeatherFromJson(Map<String, dynamic> json) => Weather(
  temperature: (json['temperature'] as num).toDouble(),
  location: json['location'] as String,
  condition: $enumDecode(_$WeatherConditionEnumMap, json['condition']),
);

Map<String, dynamic> _$WeatherToJson(Weather instance) => <String, dynamic>{
  'temperature': instance.temperature,
  'location': instance.location,
  'condition': _$WeatherConditionEnumMap[instance.condition]!,
};

const _$WeatherConditionEnumMap = {
  WeatherCondition.clear: 'clear',
  WeatherCondition.rainy: 'rainy',
  WeatherCondition.cloudy: 'cloudy',
  WeatherCondition.snowy: 'snowy',
  WeatherCondition.unknown: 'unknown',
};
