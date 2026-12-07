class SoilReading {
  final double? moisture; // %
  final double? temperature; // C
  final double? humidity; // %

  const SoilReading({this.moisture, this.temperature, this.humidity});

  static double? _num(dynamic v) =>
      v is num ? v.toDouble() : double.tryParse('$v');

  /// Keys come from BleService.sensorData.
  /// Temp/humidity are ignored when dht_valid is not true.
  factory SoilReading.fromMap(Map<String, dynamic> m) {
    final dht = m['dht_valid'] == true;
    return SoilReading(
      moisture: _num(m['soil_moisture']),
      temperature: dht ? _num(m['temperature']) : null,
      humidity: dht ? _num(m['humidity']) : null,
    );
  }
}

