import 'package:connectivity_plus/connectivity_plus.dart';
import 'db_service.dart';

class SyncService {
  static Future<bool> hasInternet() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  /// Fake sync (simulates sending data to server)
  static Future<void> syncPendingData() async {
    final db = await DBService.database;

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Mark downtime as synced
    await db.update(
      'downtime',
      {'synced': 1},
      where: 'synced = ?',
      whereArgs: [0],
    );

    // Mark maintenance as synced
    await db.update(
      'maintenance',
      {'synced': 1},
      where: 'synced = ?',
      whereArgs: [0],
    );
  }
}
