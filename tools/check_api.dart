import 'dart:async';

import '../lib/services/api_service.dart';

Future<void> main() async {
  final api = ApiService();

  print('--- ApiService check script ---');

  final registered = await api.register('Tester', 'tester@example.com', 'secret');
  print('registered: $registered');

  final loginOk = await api.login('tester@example.com', 'secret');
  print('login: $loginOk');

  // Also ensure subsequent instances see the same data
  final api2 = ApiService();
  final loginOk2 = await api2.login('tester@example.com', 'secret');
  print('login (from new instance): $loginOk2');
}
