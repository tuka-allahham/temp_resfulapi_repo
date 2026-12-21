import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_weather/search/search.dart';
import 'package:flutter_weather/settings/settings.dart';
import 'package:flutter_weather/weather/weather.dart';
import 'package:weather_repository/weather_repository.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () {
              context.read<WeatherCubit>().refreshWeather();
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings_rounded),
            onPressed: () => Navigator.of(context).push<void>(
              SettingsPage.route(),
            ),
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).colorScheme.primaryContainer,
              Theme.of(context).colorScheme.primary,
            ],
          ),
        ),
        child: RefreshIndicator(
          onRefresh: () {
            return context.read<WeatherCubit>().refreshWeather();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Center(
                child: BlocBuilder<WeatherCubit, WeatherState>(
                  builder: (context, state) {
                    if (state.status.isInitial) {
                      return const Text(
                        'Please Select a City!',
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                        ),
                      );
                    }

                    if (state.status.isLoading) {
                      return const CircularProgressIndicator(
                        color: Colors.white,
                      );
                    }

                    if (state.status.isFailure) {
                      return const Text(
                        'Something went wrong!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      );
                    }

                    final condition = state.weather.condition;

                    final weatherIcon = switch (condition) {
                      WeatherCondition.clear => Icons.wb_sunny_rounded,
                      WeatherCondition.cloudy => Icons.cloud_rounded,
                      WeatherCondition.rainy => Icons.water_drop_rounded,
                      WeatherCondition.snowy => Icons.ac_unit_rounded,
                      WeatherCondition.unknown => Icons.cloud_outlined,
                    };

                    final conditionText = switch (condition) {
                      WeatherCondition.clear => 'Clear',
                      WeatherCondition.cloudy => 'Cloudy',
                      WeatherCondition.rainy => 'Rainy',
                      WeatherCondition.snowy => 'Snowy',
                      WeatherCondition.unknown => 'Unknown',
                    };

                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.weather.location,
                          style: const TextStyle(
                            fontSize: 30,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 25),
                        Icon(
                          weatherIcon,
                          size: 110,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 15),
                        Text(
                          '${state.weather.temperature.value.toStringAsFixed(1)}°'
                          '${state.temperatureUnits.isCelsius ? 'C' : 'F'}',
                          style: const TextStyle(
                            fontSize: 65,
                            color: Colors.white,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        if (state.hasError) ...[
                          const SizedBox(height: 20),
                          const Text(
                            'Connection failed. Please try again.',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton.icon(
                            onPressed: () {
                              context.read<WeatherCubit>().refreshWeather();
                            },
                            icon: const Icon(Icons.refresh),
                            label: const Text('Try Again'),
                          ),
                        ],
                        const SizedBox(height: 10),
                        Text(
                          conditionText,
                          style: const TextStyle(
                            fontSize: 23,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 25),
                        Text(
                          'Last updated: '
                          '${state.weather.lastUpdated.hour.toString().padLeft(2, '0')}:'
                          '${state.weather.lastUpdated.minute.toString().padLeft(2, '0')}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final city = await Navigator.of(context).push<String>(
            SearchPage.route(),
          );

          if (context.mounted) {
            await context.read<WeatherCubit>().fetchWeather(city);
          }
        },
        child: const Icon(Icons.search),
      ),
    );
  }
}