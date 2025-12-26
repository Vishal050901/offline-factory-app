import 'package:flutter/material.dart';
import 'package:offline_factory_app/services/alert_service.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'providers/auth_provider.dart';
import 'providers/machine_provider.dart';
import 'providers/sync_provider.dart';

void main() {
  AlertService.startMockAlerts();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => MachineProvider()),
        ChangeNotifierProvider(create: (_) => SyncProvider()),
      ],
      child: const MyApp(),
    ),
  );
}
