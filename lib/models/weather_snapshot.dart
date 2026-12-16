class WeatherSnapshot {
  const WeatherSnapshot({
    required this.latitude,
    required this.longitude,
    required this.temperatureC,
    required this.humidity,
    required this.windKmh,
    required this.weatherCode,
    required this.fetchedAt,
    this.placeLabel = 'Current location',
  });

  final double latitude;
  final double longitude;
  final double temperatureC;
  final double humidity;
  final double windKmh;
  final int weatherCode;
  final DateTime fetchedAt;
  final String placeLabel;

  String get condition {
    if (weatherCode == 0) return 'Clear';
    if (weatherCode <= 3) return 'Partly cloudy';
    if (weatherCode <= 48) return 'Foggy';
    if (weatherCode <= 67) return 'Rain';
    if (weatherCode <= 77) return 'Snow';
    if (weatherCode <= 82) return 'Showers';
    if (weatherCode <= 99) return 'Thunderstorm';
    return 'Unknown';
  }

  factory WeatherSnapshot.fromOpenMeteo(
    Map<String, dynamic> json, {
    required double latitude,
    required double longitude,
    String placeLabel = 'Current location',
  }) {
    final current = json['current'] as Map<String, dynamic>;
    return WeatherSnapshot(
      latitude: latitude,
      longitude: longitude,
      temperatureC: (current['temperature_2m'] as num).toDouble(),
      humidity: (current['relative_humidity_2m'] as num).toDouble(),
      windKmh: (current['wind_speed_10m'] as num).toDouble(),
      weatherCode: (current['weather_code'] as num).toInt(),
      fetchedAt: DateTime.now(),
      placeLabel: placeLabel,
    );
  }

  Map<String, dynamic> toJson() => {
        'latitude': latitude,
        'longitude': longitude,
        'temperatureC': temperatureC,
        'humidity': humidity,
        'windKmh': windKmh,
        'weatherCode': weatherCode,
        'fetchedAt': fetchedAt.toIso8601String(),
        'placeLabel': placeLabel,
      };

  factory WeatherSnapshot.fromJson(Map<String, dynamic> json) {
    return WeatherSnapshot(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      temperatureC: (json['temperatureC'] as num).toDouble(),
      humidity: (json['humidity'] as num).toDouble(),
      windKmh: (json['windKmh'] as num).toDouble(),
      weatherCode: (json['weatherCode'] as num).toInt(),
      fetchedAt: DateTime.parse(json['fetchedAt'] as String),
      placeLabel: (json['placeLabel'] as String?) ?? 'Current location',
    );
  }
}
