import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_weather/main.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:weather_repository/weather_repository.dart';
// ignore: unused_import
import 'package:google_fonts/google_fonts.dart';

class FakePathProviderPlatform extends PathProviderPlatform {
  @override
  Future<String?> getTemporaryPath() async => '.';
}

void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();

    PathProviderPlatform.instance = FakePathProviderPlatform();

    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: HydratedStorageDirectory('.'),
    );
  });

  testWidgets('renders weather page', (WidgetTester tester) async {
    await tester.pumpWidget(
      WeatherApp(weatherRepository: WeatherRepository()),
    );

    expect(find.text('Please Select a City!'), findsOneWidget);
  });
}