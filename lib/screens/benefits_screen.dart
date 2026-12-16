import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BenefitsScreen extends StatelessWidget {
  const BenefitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Benefits')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        children: const [
          _Benefit(
            icon: Icons.my_location,
            title: 'Location permission flow',
            body: 'Practice requesting, denying, and recovering from GPS permission states.',
          ),
          _Benefit(
            icon: Icons.cloud_sync,
            title: 'Real HTTP + JSON',
            body: 'Open-Meteo returns JSON you parse into a typed WeatherSnapshot model.',
          ),
          _Benefit(
            icon: Icons.hourglass_top,
            title: 'Loading & error UI',
            body: 'Dedicated screens for in-flight requests and failures — a Level 2 essential.',
          ),
          _Benefit(
            icon: Icons.offline_bolt,
            title: 'Graceful fallback',
            body: 'Optionally show the last cached reading when the network fails.',
          ),
        ],
      ),
    );
  }
}

class _Benefit extends StatelessWidget {
  const _Benefit({required this.icon, required this.title, required this.body});
  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: WeatherColors.sky, size: 28),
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
