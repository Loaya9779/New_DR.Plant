import 'dart:async';

import 'package:dr_plant/core/services/ble_service.dart';
import 'package:dr_plant/features/soil_monitoring/cubit/soil_monitoring_state.dart';
import 'package:dr_plant/features/soil_monitoring/data/models/soil_data_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class SoilCubit extends Cubit<SoilState> {
  final BleService _ble;
  StreamSubscription<Map<String, dynamic>>? _dataSub;
  StreamSubscription<bool>? _connSub;

  SoilCubit(this._ble) : super(const SoilState()) {
    connect();
  }

  /// Also used by the refresh button when the ESP32 is disconnected.
  Future<void> connect() async {
    if (state.connecting || state.connected) return;
    emit(state.copyWith(connecting: true, clearError: true));
    try {
      await _ble.scanAndConnect();
      _dataSub ??= _ble.sensorData.listen((data) {
        if (isClosed) return;
        emit(state.copyWith(
          reading: SoilReading.fromMap(data),
          lastUpdate: DateTime.now(),
        ));
      });
      _connSub ??= _ble.connectionStatus.listen((c) {
        if (!isClosed) emit(state.copyWith(connected: c));
      });
      if (!isClosed) emit(state.copyWith(connected: true, connecting: false));
    } catch (e) {
      if (!isClosed) {
        emit(state.copyWith(
          connected: false,
          connecting: false,
          error: e.toString().replaceFirst('Exception: ', ''),
        ));
      }
    }
  }

  @override
  Future<void> close() async {
    await _dataSub?.cancel();
    await _connSub?.cancel();
    await _ble.disconnect();
    _ble.dispose();
    return super.close();
  }
}

