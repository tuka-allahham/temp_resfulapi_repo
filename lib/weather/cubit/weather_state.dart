part of 'weather_cubit.dart';

enum WeatherStatus { initial, loading, success, failure }

extension WeatherStatusX on WeatherStatus {
  bool get isInitial => this == .initial;

  bool get isLoading => this == .loading;

  bool get isSuccess => this == .success;

  bool get isFailure => this == .failure;
}

@JsonSerializable()
final class WeatherState extends Equatable {
  WeatherState({
    this.status = .initial,
    this.temperatureUnits = .celsius,
    this.hasError = false,
    Weather? weather,
  }) : weather = weather ?? .empty;

  factory WeatherState.fromJson(Map<String, dynamic> json) =>
      _$WeatherStateFromJson(json);

  final WeatherStatus status;
  final Weather weather;
  final TemperatureUnits temperatureUnits;
  final bool hasError;

  WeatherState copyWith({
    WeatherStatus? status,
    TemperatureUnits? temperatureUnits,
    Weather? weather,
    bool? hasError,
  }) {
    return WeatherState(
      status: status ?? this.status,
      temperatureUnits: temperatureUnits ?? this.temperatureUnits,
      weather: weather ?? this.weather,
      hasError: hasError ?? this.hasError,
    );
  }

  Map<String, dynamic> toJson() => _$WeatherStateToJson(this);

  @override
  List<Object?> get props => [
        status,
        temperatureUnits,
        weather,
        hasError,
      ];
}