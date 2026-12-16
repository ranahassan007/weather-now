import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_theme.dart';
import '../widgets/brand_logo.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _email() async {
    final uri = Uri(
      scheme: 'mailto',
      path: 'ranahassan007@yahoo.com',
      queryParameters: {'subject': 'Weather Now feedback'},
    );
    await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
        children: [
          const Center(child: BrandLogo(height: 72)),
          const SizedBox(height: 20),
          const Text(
            'Weather Now',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: WeatherColors.deep,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'by RHproductions',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: WeatherColors.gold.withValues(alpha: 0.95),
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Level 2 practice app: location permission, Open-Meteo weather API, JSON parsing, plus loading and error screens.',
            textAlign: TextAlign.center,
            style: TextStyle(color: WeatherColors.muted, height: 1.5),
          ),
          const SizedBox(height: 28),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.email_outlined, color: WeatherColors.sky),
            title: const Text('Contact'),
            subtitle: const Text('ranahassan007@yahoo.com'),
            onTap: _email,
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.code, color: WeatherColors.sky),
            title: Text('Built with'),
            subtitle: Text('Flutter · http · geolocator · Open-Meteo'),
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.info_outline, color: WeatherColors.sky),
            title: Text('Version'),
            subtitle: Text('1.0.0'),
          ),
        ],
      ),
    );
  }
}
