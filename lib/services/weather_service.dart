import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/weather_snapshot.dart';

class WeatherException implements Exception {
  WeatherException(this.message);
  final String message;
  @override
  String toString() => message;
}

class WeatherService {
  WeatherService._();
  static final WeatherService instance = WeatherService._();

  static const _cacheKey = 'weather_cache_v1';

  Future<Position> _resolvePosition() async {
    final enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) {
      throw WeatherException(
        'Location services are off. Enable GPS, or try again.',
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied) {
      throw WeatherException(
        'Location permission denied. Allow location to fetch weather.',
      );
    }
    if (permission == LocationPermission.deniedForever) {
      throw WeatherException(
        'Location permanently denied. Open system settings to allow it.',
      );
    }

    return Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.medium,
      ),
    );
  }

  Future<WeatherSnapshot> fetchCurrent({bool forceRefresh = false}) async {
    final position = await _resolvePosition();
    final uri = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=${position.latitude}'
      '&longitude=${position.longitude}'
      '&current=temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m'
      '&timezone=auto',
    );

    final response = await http.get(uri).timeout(const Duration(seconds: 12));
    if (response.statusCode != 200) {
      throw WeatherException('Weather API error (${response.statusCode}).');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final snapshot = WeatherSnapshot.fromOpenMeteo(
      json,
      latitude: position.latitude,
      longitude: position.longitude,
      placeLabel:
          '${position.latitude.toStringAsFixed(2)}, ${position.longitude.toStringAsFixed(2)}',
    );
    await _saveCache(snapshot);
    return snapshot;
  }

  Future<void> _saveCache(WeatherSnapshot snapshot) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_cacheKey, jsonEncode(snapshot.toJson()));
  }

  Future<WeatherSnapshot?> loadCache() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_cacheKey);
    if (raw == null) return null;
    return WeatherSnapshot.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }
}
