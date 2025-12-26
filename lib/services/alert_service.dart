import 'dart:async';
import 'package:uuid/uuid.dart';
import 'db_service.dart';

class AlertService {
  static Timer? _timer;

  static void startMockAlerts() {
    _timer = Timer.periodic(const Duration(seconds: 10), (_) async {
      final db = await DBService.database;
      final id = const Uuid().v4();

      await db.insert('alerts', {
        'id': id,
        'machineId': 'M-101',
        'message': 'Idle > 30 minutes',
        'severity': 'high',
        'status': 'CREATED',
        'actedBy': null,
        'timestamp': DateTime.now().toIso8601String(),
      });
    });
  }

  static void stopMockAlerts() {
    _timer?.cancel();
  }
}
