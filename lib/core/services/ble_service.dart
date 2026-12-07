
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:permission_handler/permission_handler.dart';

class BleService {
  static const String deviceName = 'DrPlant_ESP32';

  static const String serviceUuid =
      '4fafc201-1fb5-459e-8fcc-c5c9c331914b';

  static const String characteristicUuid =
      'beb5483e-36e1-4688-b7f5-ea07361b26a8';

  BluetoothDevice? _device;
  BluetoothCharacteristic? _characteristic;

  StreamSubscription<List<int>>? _dataSubscription;
  StreamSubscription<BluetoothConnectionState>? _connectionSubscription;

  final StreamController<Map<String, dynamic>> _dataController =
      StreamController<Map<String, dynamic>>.broadcast();

  final StreamController<bool> _connectionController =
      StreamController<bool>.broadcast();

  Stream<Map<String, dynamic>> get sensorData => _dataController.stream;

  Stream<bool> get connectionStatus => _connectionController.stream;

  bool _isConnected = false;

  bool get isConnected => _isConnected;

  Future<void> _requestPermissions() async {
    if (!Platform.isAndroid) return;

    final androidInfo = await DeviceInfoPlugin().androidInfo;
    final sdkInt = androidInfo.version.sdkInt;

    final permissions = sdkInt >= 31
        ? [
            Permission.bluetoothScan,
            Permission.bluetoothConnect,
          ]
        : [
            Permission.locationWhenInUse,
          ];

    final statuses = await permissions.request();

    final denied = statuses.values.any((status) => !status.isGranted);

    if (denied) {
      throw Exception(
        'Bluetooth permissions are required to connect to the sensor.',
      );
    }
  }

  Future<void> scanAndConnect() async {
    try {
      await _requestPermissions();

      final adapterState = await FlutterBluePlus.adapterState.first;

      if (adapterState != BluetoothAdapterState.on) {
        throw Exception('Please turn on Bluetooth.');
      }

      await FlutterBluePlus.stopScan();

      final scanFuture = FlutterBluePlus.onScanResults
          .firstWhere((results) {
            return results.any((result) {
              final name = result.advertisementData.advName.isNotEmpty
                  ? result.advertisementData.advName
                  : result.device.platformName;

              return name == deviceName;
            });
          })
          .timeout(const Duration(seconds: 20));

      await FlutterBluePlus.startScan(
        withNames: [deviceName],
        timeout: const Duration(seconds: 20),
      );

      final results = await scanFuture;

      await FlutterBluePlus.stopScan();

      final result = results.firstWhere((result) {
        final name = result.advertisementData.advName.isNotEmpty
            ? result.advertisementData.advName
            : result.device.platformName;

        return name == deviceName;
      });

      _device = result.device;

      await _device!.connect(
        license: License.nonprofit,
        timeout: const Duration(seconds: 15),
      );

      _connectionSubscription =
          _device!.connectionState.listen((state) {
        _isConnected = state == BluetoothConnectionState.connected;
        _connectionController.add(_isConnected);

        if (!_isConnected) {
          _characteristic = null;
        }
      });

      _device!.cancelWhenDisconnected(
        _connectionSubscription!,
        delayed: true,
        next: true,
      );

      final services = await _device!.discoverServices();

      final service = services.firstWhere(
        (service) => service.uuid == Guid(serviceUuid),
        orElse: () => throw Exception('BLE Service not found.'),
      );

      _characteristic = service.characteristics.firstWhere(
        (characteristic) =>
            characteristic.uuid == Guid(characteristicUuid),
        orElse: () => throw Exception('BLE Characteristic not found.'),
      );

      _dataSubscription =
          _characteristic!.onValueReceived.listen((value) {
        if (value.isEmpty) return;

        try {
          final decoded = utf8.decode(value);
          final jsonData =
              jsonDecode(decoded) as Map<String, dynamic>;

          _dataController.add(jsonData);
        } catch (e) {
          _dataController.addError(
            Exception('Invalid sensor data: $e'),
          );
        }
      });

      _device!.cancelWhenDisconnected(_dataSubscription!);

      await _characteristic!.setNotifyValue(true);

    } catch (e) {
      await FlutterBluePlus.stopScan();
      _isConnected = false;
      _connectionController.add(false);
      rethrow;
    }
  }

  Future<void> disconnect() async {
    await _dataSubscription?.cancel();
    await _connectionSubscription?.cancel();

    if (_device != null) {
      await _device!.disconnect();
    }

    _device = null;
    _characteristic = null;
    _isConnected = false;

    _connectionController.add(false);
  }

  Future<void> dispose() async {
    await disconnect();
    await _dataController.close();
    await _connectionController.close();
  }
}
