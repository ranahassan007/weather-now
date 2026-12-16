import 'package:flutter_test/flutter_test.dart';
import 'package:weather_now/models/weather_snapshot.dart';
import 'package:weather_now/services/settings_service.dart';

void main() {
  test('WeatherSnapshot parses Open-Meteo JSON', () {
    final snap = WeatherSnapshot.fromOpenMeteo(
      {
        'current': {
          'temperature_2m': 22.5,
          'relative_humidity_2m': 48,
          'weather_code': 1,
          'wind_speed_10m': 12.3,
        },
      },
      latitude: 24.86,
      longitude: 67.00,
    );
    expect(snap.temperatureC, 22.5);
    expect(snap.condition, 'Partly cloudy');
    expect(snap.toJson()['weatherCode'], 1);
  });

  test('SettingsService formats Fahrenheit', () {
    final settings = SettingsService.instance;
    settings.useFahrenheit = true;
    expect(settings.formatTemp(0), contains('32.0'));
  });
}
