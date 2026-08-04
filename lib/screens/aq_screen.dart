import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';
import '../l10n/app_localizations.dart';

class AQScreen extends StatefulWidget {
  const AQScreen({super.key});

  @override
  State<AQScreen> createState() => _AQScreenState();
}

class _AQScreenState extends State<AQScreen> {
  bool _loading = false;
  String? _error;
  double? _pm25;
  double? _temperatureC;
  double? _humidity;
  double? _windSpeedKmh;
  double? _rainMm;
  double? _rainChancePct;
  String _locationLabel = 'Location not loaded';

  @override
  void initState() {
    super.initState();
    _loadAirQuality();
  }

  Future<void> _loadAirQuality() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final status = await Permission.locationWhenInUse.request();
      if (!status.isGranted) {
        throw Exception('Location permission is required to fetch air quality.');
      }

      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception('Location services are turned off. Please enable GPS.');
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
      );

      final lat = position.latitude;
      final lon = position.longitude;

      final aqUri = Uri.parse(
        'https://air-quality-api.open-meteo.com/v1/air-quality'
        '?latitude=$lat&longitude=$lon&hourly=pm2_5&forecast_days=1',
      );
      final weatherUri = Uri.parse(
        'https://api.open-meteo.com/v1/forecast'
        '?latitude=$lat&longitude=$lon'
        '&current=temperature_2m,relative_humidity_2m,wind_speed_10m,precipitation,rain'
        '&hourly=precipitation_probability'
        '&forecast_days=1',
      );

      final responses = await Future.wait([http.get(aqUri), http.get(weatherUri)]);
      final aqResponse = responses[0];
      final weatherResponse = responses[1];

      if (aqResponse.statusCode != 200 || weatherResponse.statusCode != 200) {
        throw Exception('Failed to fetch AQ data. Please try again.');
      }

      final aqBody = jsonDecode(aqResponse.body) as Map<String, dynamic>;
      final aqHourly = aqBody['hourly'] as Map<String, dynamic>?;
      final values = aqHourly?['pm2_5'] as List<dynamic>?;
      final pm25 = (values != null && values.isNotEmpty)
          ? (values.first as num).toDouble()
          : null;

      final weatherBody =
          jsonDecode(weatherResponse.body) as Map<String, dynamic>;
      final current = weatherBody['current'] as Map<String, dynamic>?;
      final weatherHourly = weatherBody['hourly'] as Map<String, dynamic>?;

      double? asDouble(dynamic value) => value is num ? value.toDouble() : null;

      final temperatureC = asDouble(current?['temperature_2m']);
      final humidity = asDouble(current?['relative_humidity_2m']);
      final windSpeedKmh = asDouble(current?['wind_speed_10m']);
      final rainMm = asDouble(current?['rain']) ?? asDouble(current?['precipitation']);

      final rainChanceList = weatherHourly?['precipitation_probability'] as List<dynamic>?;
      final rainChancePct =
          (rainChanceList != null && rainChanceList.isNotEmpty)
              ? asDouble(rainChanceList.first)
              : null;

      if (!mounted) return;
      setState(() {
        _pm25 = pm25;
        _temperatureC = temperatureC;
        _humidity = humidity;
        _windSpeedKmh = windSpeedKmh;
        _rainMm = rainMm;
        _rainChancePct = rainChancePct;
        _locationLabel =
            '${lat.toStringAsFixed(4)}, ${lon.toStringAsFixed(4)}';
      });
    } on Exception catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  String _category(AppLocalizations l10n, double value) {
    if (value <= 12) return l10n.aqCategoryGood;
    if (value <= 35.4) return l10n.aqCategoryModerate;
    if (value <= 55.4) return l10n.aqCategoryUnhealthySensitive;
    if (value <= 150.4) return l10n.aqCategoryUnhealthy;
    return l10n.aqCategoryVeryUnhealthy;
  }

  Color _categoryColor(double value) {
    if (value <= 12) return Colors.green;
    if (value <= 35.4) return Colors.orange;
    if (value <= 55.4) return Colors.deepOrange;
    if (value <= 150.4) return Colors.red;
    return Colors.purple;
  }

  List<String> _farmerAdvisories(AppLocalizations l10n) {
    final tips = <String>[];

    if ((_rainChancePct ?? 0) >= 60 || (_rainMm ?? 0) >= 1.0) {
      tips.add(l10n.tipRainLikely);
    }
    if ((_windSpeedKmh ?? 0) >= 20) {
      tips.add(l10n.tipStrongWind);
    }
    if ((_temperatureC ?? 0) >= 35) {
      tips.add(l10n.tipHighHeat);
    }
    if ((_humidity ?? 0) >= 85) {
      tips.add(l10n.tipHighHumidity);
    }

    if (tips.isEmpty) {
      tips.add(l10n.tipStableWeather);
    }

    return tips;
  }

  String _valueOrDash(double? value, {int digits = 0}) {
    if (value == null) return '--';
    return value.toStringAsFixed(digits);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final pm = _pm25;
    final hasData = pm != null;
    final hasWeather = _temperatureC != null ||
        _humidity != null ||
        _windSpeedKmh != null ||
        _rainChancePct != null;
    final tips = _farmerAdvisories(l10n);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.airQualityTitle),
        centerTitle: false,
      ),
      body: RefreshIndicator(
        onRefresh: _loadAirQuality,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.currentPm25, style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    if (_loading)
                      const Center(child: CircularProgressIndicator())
                    else if (_error != null)
                      Text(_error!, style: TextStyle(color: Colors.red.shade700))
                    else if (hasData)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${pm.toStringAsFixed(1)} ug/m3',
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            _category(l10n, pm),
                            style: TextStyle(
                              color: _categoryColor(pm),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      )
                    else
                      Text(l10n.noAqData),
                    const SizedBox(height: 12),
                    Text(
                      l10n.locationLabel(_locationLabel),
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.farmWeather,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 10),
                    if (_loading && !hasWeather)
                      const Center(child: CircularProgressIndicator())
                    else
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _WeatherChip(
                            icon: Icons.thermostat,
                            label: l10n.tempLabel,
                            value: '${_valueOrDash(_temperatureC, digits: 1)} degC',
                          ),
                          _WeatherChip(
                            icon: Icons.water_drop,
                            label: l10n.humidityLabel,
                            value: '${_valueOrDash(_humidity)}%',
                          ),
                          _WeatherChip(
                            icon: Icons.air,
                            label: l10n.windLabel,
                            value: '${_valueOrDash(_windSpeedKmh, digits: 1)} km/h',
                          ),
                          _WeatherChip(
                            icon: Icons.umbrella,
                            label: l10n.rainChanceLabel,
                            value: '${_valueOrDash(_rainChancePct)}%',
                          ),
                          _WeatherChip(
                            icon: Icons.grain,
                            label: l10n.rainLabel,
                            value: '${_valueOrDash(_rainMm, digits: 1)} mm',
                          ),
                        ],
                      ),
                    const SizedBox(height: 14),
                    Text(
                      l10n.farmerAdvisories,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    ...tips.map(
                      (tip) => Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 2),
                              child: Icon(Icons.check_circle_outline, size: 16),
                            ),
                            const SizedBox(width: 8),
                            Expanded(child: Text(tip)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _loading ? null : _loadAirQuality,
              icon: const Icon(Icons.refresh),
              label: Text(l10n.refresh),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeatherChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _WeatherChip({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16),
          const SizedBox(width: 6),
          Text('$label: $value'),
        ],
      ),
    );
  }
}

