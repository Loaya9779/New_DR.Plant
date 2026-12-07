
import 'package:dr_plant/features/soil_monitoring/data/models/soil_data_model.dart';

class SoilState {
  final SoilReading? reading;
  final bool connected;
  final bool connecting;
  final String? error;
  final DateTime? lastUpdate;

  const SoilState({
    this.reading,
    this.connected = false,
    this.connecting = false,
    this.error,
    this.lastUpdate,
  });

  SoilState copyWith({
    SoilReading? reading,
    bool? connected,
    bool? connecting,
    String? error,
    bool clearError = false,
    DateTime? lastUpdate,
  }) =>
      SoilState(
        reading: reading ?? this.reading,
        connected: connected ?? this.connected,
        connecting: connecting ?? this.connecting,
        error: clearError ? null : (error ?? this.error),
        lastUpdate: lastUpdate ?? this.lastUpdate,
      );
}

