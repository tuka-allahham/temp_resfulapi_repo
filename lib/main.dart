import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_weather/app.dart';
import 'package:flutter_weather/weather/weather.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'package:weather_repository/weather_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(
      (await getTemporaryDirectory()).path,
    ),
  );

  final weatherRepository = WeatherRepository();

  runApp(
    WeatherApp(weatherRepository: weatherRepository),
  );
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({
    required this.weatherRepository,
    super.key,
  });

  final WeatherRepository weatherRepository;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: weatherRepository,
      child: BlocProvider(
        create: (_) => WeatherCubit(weatherRepository),
        child: const WeatherAppView(),
      ),
    );
  }
}