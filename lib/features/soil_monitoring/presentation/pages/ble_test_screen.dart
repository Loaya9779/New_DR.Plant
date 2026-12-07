// import 'dart:async';

// import 'package:dr_plant/core/services/ble_service.dart';
// import 'package:flutter/material.dart';

// void main() {
//   runApp(MaterialApp(
//     home:BleTestScreen()
//   ));
// }

// class BleTestScreen extends StatefulWidget {
//   const BleTestScreen({super.key});

//   @override
//   State<BleTestScreen> createState() => _BleTestScreenState();
// }

// class _BleTestScreenState extends State<BleTestScreen> {
//   final BleService _bleService = BleService();

//   StreamSubscription<Map<String, dynamic>>? _dataSubscription;
//   StreamSubscription<bool>? _connectionSubscription;

//   bool _isConnecting = false;
//   bool _isConnected = false;

//   String _status = 'Disconnected';
//   Map<String, dynamic>? _sensorData;

//   Future<void> _connect() async {
//     if (_isConnecting || _isConnected) return;

//     setState(() {
//       _isConnecting = true;
//       _status = 'Searching for ESP32...';
//     });

//     try {
//       await _bleService.scanAndConnect();

//       _dataSubscription ??= _bleService.sensorData.listen((data) {
//         if (!mounted) return;
//         setState(() => _sensorData = data);
//       });

//       _connectionSubscription ??= _bleService.connectionStatus.listen((
//         connected,
//       ) {
//         if (!mounted) return;

//         setState(() {
//           _isConnected = connected;
//           _status = connected ? 'Connected' : 'Disconnected';
//         });
//       });

//       if (!mounted) return;

//       setState(() {
//         _isConnected = true;
//         _status = 'Connected';
//       });
//     } catch (e) {
//       if (!mounted) return;

//       setState(() {
//         _status = e.toString().replaceFirst('Exception: ', '');
//         _isConnected = false;
//       });
//     } finally {
//       if (mounted) {
//         setState(() => _isConnecting = false);
//       }
//     }
//   }

//   Future<void> _disconnect() async {
//     await _bleService.disconnect();

//     if (!mounted) return;

//     setState(() {
//       _isConnected = false;
//       _status = 'Disconnected';
//     });
//   }

//   @override
//   void dispose() {
//     _dataSubscription?.cancel();
//     _connectionSubscription?.cancel();
//     _bleService.dispose();
//     super.dispose();
//   }

//   Widget _reading(String title, String value, String unit) {
//     return Card(
//       child: ListTile(
//         title: Text(title),
//         trailing: Text(
//           '$value $unit',
//           style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final data = _sensorData;

//     return Scaffold(
//       appBar: AppBar(title: const Text('BLE Sensor Test')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             Text(
//               'Connection: $_status',
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),

//             ElevatedButton(
//               onPressed: _isConnecting || _isConnected ? null : _connect,
//               child: Text(_isConnecting ? 'Connecting...' : 'Connect to ESP32'),
//             ),

//             ElevatedButton(
//               onPressed: _isConnected ? _disconnect : null,
//               child: const Text('Disconnect'),
//             ),

//             const Divider(height: 32),

//             _reading(
//               'Soil Moisture',
//               data?['soil_moisture']?.toString() ?? '--',
//               '%',
//             ),

//             _reading(
//               'Temperature',
//               data?['temperature']?.toString() ?? '--',
//               '°C',
//             ),

//             _reading(
//               'Air Humidity',
//               data?['humidity']?.toString() ?? '--',
//               '%',
//             ),

//             _reading(
//               'Raw Soil Value',
//               data?['soil_raw']?.toString() ?? '--',
//               '',
//             ),

//             _reading(
//               'DHT Sensor',
//               data?['dht_valid'] == true ? 'Working' : 'Not available',
//               '',
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
