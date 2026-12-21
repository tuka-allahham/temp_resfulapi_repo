import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_weather/weather/weather.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  static Route<void> route() {
    return MaterialPageRoute<void>(
      builder: (_) => const SettingsPage(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: BlocBuilder<WeatherCubit, WeatherState>(
        builder: (context, state) {
          return ListView(
            children: [
              SwitchListTile(
                title: const Text('Temperature Units'),
                subtitle: Text(
                  state.temperatureUnits.isCelsius
                      ? 'Celsius'
                      : 'Fahrenheit',
                ),
                value: state.temperatureUnits.isFahrenheit,
                onChanged: (_) {
                  context.read<WeatherCubit>().toggleUnits();
                },
              ),
            ],
          );
        },
      ),
    );
  }
}