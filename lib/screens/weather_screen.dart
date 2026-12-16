import 'package:flutter/material.dart';

import '../models/weather_snapshot.dart';
import '../services/settings_service.dart';
import '../services/weather_service.dart';
import '../theme/app_theme.dart';
import '../widgets/app_drawer.dart';
import '../widgets/brand_logo.dart';

enum _UiState { loading, ready, error }

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final _settings = SettingsService.instance;
  final _weather = WeatherService.instance;

  _UiState _state = _UiState.loading;
  WeatherSnapshot? _snapshot;
  String? _error;
  bool _showingCache = false;

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await _settings.load();
    await _load();
  }

  Future<void> _reloadSettings() async {
    await _settings.load();
    setState(() {});
  }

  Future<void> _load() async {
    setState(() {
      _state = _UiState.loading;
      _error = null;
      _showingCache = false;
    });
    try {
      final snap = await _weather.fetchCurrent();
      if (!mounted) return;
      setState(() {
        _snapshot = snap;
        _state = _UiState.ready;
      });
    } catch (e) {
      WeatherSnapshot? cached;
      if (_settings.useCachedOnError) {
        cached = await _weather.loadCache();
      }
      if (!mounted) return;
      if (cached != null) {
        setState(() {
          _snapshot = cached;
          _showingCache = true;
          _error = e.toString();
          _state = _UiState.ready;
        });
      } else {
        setState(() {
          _error = e.toString();
          _state = _UiState.error;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(onSettingsChanged: _reloadSettings),
      appBar: AppBar(
        title: const Row(
          children: [
            BrandIconMark(size: 28),
            SizedBox(width: 10),
            Text('Weather Now', style: TextStyle(fontWeight: FontWeight.w800)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _state == _UiState.loading ? null : _load,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(child: _body()),
    );
  }

  Widget _body() {
    switch (_state) {
      case _UiState.loading:
        return const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 16),
              Text(
                'Getting location & weather…',
                style: TextStyle(color: WeatherColors.muted),
              ),
            ],
          ),
        );
      case _UiState.error:
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.cloud_off, size: 64, color: WeatherColors.muted),
              const SizedBox(height: 16),
              const Text(
                'Could not load weather',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: WeatherColors.deep,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _error ?? 'Unknown error',
                textAlign: TextAlign.center,
                style: const TextStyle(color: WeatherColors.muted, height: 1.4),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _load,
                icon: const Icon(Icons.refresh),
                label: const Text('Try again'),
              ),
            ],
          ),
        );
      case _UiState.ready:
        final snap = _snapshot!;
        return RefreshIndicator(
          onRefresh: _load,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              const Text(
                'LOCATION · OPEN-METEO · JSON',
                style: TextStyle(
                  color: WeatherColors.muted,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w700,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 8),
              if (_showingCache)
                Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: WeatherColors.gold.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Showing last saved weather. Live fetch failed: $_error',
                    style: const TextStyle(color: WeatherColors.ink),
                  ),
                ),
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: WeatherColors.sky,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      snap.placeLabel,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _settings.formatTemp(snap.temperatureC),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 56,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      snap.condition,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        _stat('Humidity', '${snap.humidity.toStringAsFixed(0)}%'),
                        _stat('Wind', '${snap.windKmh.toStringAsFixed(1)} km/h'),
                        _stat('Code', '${snap.weatherCode}'),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Updated ${_formatTime(snap.fetchedAt)}',
                style: const TextStyle(color: WeatherColors.muted),
              ),
              const SizedBox(height: 8),
              const Text(
                'Pull down to refresh. Grant location permission when asked.',
                style: TextStyle(color: WeatherColors.muted, height: 1.4),
              ),
            ],
          ),
        );
    }
  }

  Widget _stat(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 12),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour.toString().padLeft(2, '0');
    final m = dt.minute.toString().padLeft(2, '0');
    return '$h:$m';
  }
}
