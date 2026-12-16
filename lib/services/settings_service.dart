import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  SettingsService._();
  static final SettingsService instance = SettingsService._();

  bool useFahrenheit = false;
  bool useCachedOnError = true;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    useFahrenheit = prefs.getBool('fahrenheit') ?? false;
    useCachedOnError = prefs.getBool('cache_on_error') ?? true;
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('fahrenheit', useFahrenheit);
    await prefs.setBool('cache_on_error', useCachedOnError);
  }

  String formatTemp(double celsius) {
    if (!useFahrenheit) return '${celsius.toStringAsFixed(1)}°C';
    final f = celsius * 9 / 5 + 32;
    return '${f.toStringAsFixed(1)}°F';
  }
}
