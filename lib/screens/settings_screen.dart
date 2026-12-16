import 'package:flutter/material.dart';

import '../services/settings_service.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _settings = SettingsService.instance;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await _settings.load();
    setState(() => _ready = true);
  }

  Future<void> _persist() async {
    await _settings.save();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Settings saved')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                SwitchListTile(
                  title: const Text('Use Fahrenheit'),
                  subtitle: const Text('Show temperature in °F instead of °C'),
                  value: _settings.useFahrenheit,
                  activeColor: WeatherColors.sky,
                  onChanged: (v) async {
                    setState(() => _settings.useFahrenheit = v);
                    await _persist();
                  },
                ),
                SwitchListTile(
                  title: const Text('Show cached weather on error'),
                  subtitle: const Text(
                    'If live fetch fails, display the last saved reading',
                  ),
                  value: _settings.useCachedOnError,
                  activeColor: WeatherColors.sky,
                  onChanged: (v) async {
                    setState(() => _settings.useCachedOnError = v);
                    await _persist();
                  },
                ),
              ],
            ),
    );
  }
}
