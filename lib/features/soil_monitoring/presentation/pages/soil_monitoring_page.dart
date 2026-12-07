import 'dart:async';

import 'package:dr_plant/core/services/ble_service.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

import '../widgets/field_info_card.dart';
import '../widgets/soil_quality_card.dart';
import '../widgets/soil_metrics_section.dart';
import '../widgets/nutrient_analysis_card.dart';
import '../widgets/recommendations_card.dart';
import '../widgets/sensor_info_card.dart';
import '../widgets/soil_action_buttons.dart';

class PlantHealthScreen extends StatefulWidget {
  final VoidCallback? onRefresh;
  final VoidCallback? onHistory;

  const PlantHealthScreen({super.key, this.onRefresh, this.onHistory});

  @override
  State<PlantHealthScreen> createState() => _PlantHealthScreenState();
}

class _PlantHealthScreenState extends State<PlantHealthScreen> {
  final BleService _ble = BleService();
  StreamSubscription<Map<String, dynamic>>? _dataSub;
  StreamSubscription<bool>? _connSub;
  Timer? _ticker;

  bool _connecting = false;
  bool _connected = false;
  double? _moisture;
  double? _temperature;
  double? _humidity;
  DateTime? _lastUpdate;
  String? _raw; // TEMP debug

  @override
  void initState() {
    super.initState();
    // Keeps "Last Reading: x seconds ago" fresh.
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _lastUpdate != null) setState(() {});
    });
    _connect();
  }

  // Lowercase keys, letters and digits only (soil_moisture -> soilmoisture).
  Map<String, dynamic> _normalize(Map<String, dynamic> d) => {
        for (final e in d.entries)
          e.key.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), ''): e.value,
      };

  dynamic _find(Map<String, dynamic> m, List<String> parts, {String? skip}) {
    for (final e in m.entries) {
      if (skip != null && e.key.contains(skip)) continue;
      if (parts.any(e.key.contains) && _toNum(e.value) != null) return e.value;
    }
    return null;
  }

  double? _toNum(dynamic v) {
    var n = v is num ? v.toDouble() : double.tryParse('$v');
    if (n == null && v is String) {
      n = double.tryParse(v.replaceAll(RegExp(r'[^0-9.\-]'), ''));
    }
    return (n == null || n.isNaN || n.isInfinite) ? null : n;
  }

  Future<void> _connect() async {
    if (_connecting || _connected) return;
    setState(() => _connecting = true);
    try {
      await _ble.scanAndConnect();
      _dataSub ??= _ble.sensorData.listen((data) {
        if (!mounted) return;
        final map = _normalize(data);
        final v = data['dht_valid'];
        final dht = !(v == false || v == 0 || '$v' == 'false' || '$v' == '0');
        setState(() {
          _moisture = _toNum(_find(map, ['moist']) ?? _find(map, ['soil'], skip: 'raw'));
          _temperature = dht ? _toNum(_find(map, ['temp'])) : null;
          _humidity = dht ? _toNum(_find(map, ['humid'])) : null;
          _lastUpdate = DateTime.now();
          _raw = data.toString(); // TEMP debug
        });
      });
      _connSub ??= _ble.connectionStatus.listen((c) {
        if (mounted) setState(() => _connected = c);
      });
      if (mounted) setState(() => _connected = true);
    } catch (_) {
      if (mounted) setState(() => _connected = false);
    } finally {
      if (mounted) setState(() => _connecting = false);
    }
  }

  @override
  void dispose() {
    _ticker?.cancel();
    _dataSub?.cancel();
    _connSub?.cancel();
    _ble.disconnect();
    _ble.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Soil Health'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            FieldInfoCard(lastUpdate: _lastUpdate),
            const SizedBox(height: 14),

            SoilQualityCard(moisture: _moisture, connected: _connected),
            const SizedBox(height: 14),

            SoilMetricsSection(
              moisture: _moisture,
              temperature: _temperature,
              humidity: _humidity,
            ),
            const SizedBox(height: 14),

            const NutrientAnalysisCard(),
            const SizedBox(height: 14),

            RecommendationsCard(moisture: _moisture),
            const SizedBox(height: 14),

            SensorInfoCard(
              connected: _connected,
              connecting: _connecting,
              raw: _raw,
            ),
            const SizedBox(height: 14),

            SoilActionButtons(
              connected: _connected,
              connecting: _connecting,
              onConnect: _connect,
              onRefresh: widget.onRefresh,
              onHistory: widget.onHistory,
            ),
          ],
        ),
      ),
    );
  }
}

