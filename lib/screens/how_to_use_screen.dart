import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class HowToUseScreen extends StatelessWidget {
  const HowToUseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('How to use')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: const [
          _Step(
            number: '1',
            title: 'Allow location',
            body:
                'When prompted, grant location permission so the app can find your coordinates.',
          ),
          _Step(
            number: '2',
            title: 'Wait for loading',
            body:
                'The loading screen appears while GPS and the Open-Meteo API respond.',
          ),
          _Step(
            number: '3',
            title: 'Read the weather card',
            body:
                'Temperature, condition, humidity, and wind are parsed from JSON.',
          ),
          _Step(
            number: '4',
            title: 'Handle errors',
            body:
                'If permission or network fails, you see an error screen with Try again. Cached weather may still show.',
          ),
          _Step(
            number: '5',
            title: 'Refresh',
            body: 'Pull down or tap refresh to fetch a new reading.',
          ),
        ],
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.title, required this.body});
  final String number;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: WeatherColors.sky,
            foregroundColor: Colors.white,
            child: Text(number, style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: WeatherColors.deep,
                  ),
                ),
                const SizedBox(height: 4),
                Text(body, style: const TextStyle(color: WeatherColors.muted, height: 1.45)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
