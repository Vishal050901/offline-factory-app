import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/downtime.dart';
import '../models/maintenance.dart';
import '../services/db_service.dart';
import '../services/sync_service.dart';

class SyncProvider extends ChangeNotifier {
  List<Downtime> pendingDowntime = [];

  Future<void> addDowntime({
    required String machineId,
    required String reason,
  }) async {
    final db = await DBService.database;
    final id = const Uuid().v4();

    final downtime = Downtime(
      id: id,
      machineId: machineId,
      reason: reason,
      startTime: DateTime.now().toIso8601String(),
      endTime: null,
      synced: 0,
    );

    await db.insert('downtime', downtime.toMap());
    pendingDowntime.add(downtime);
    notifyListeners();
  }


  List<Maintenance> maintenanceList = [];

  Future<void> addMaintenance({
    required String machineId,
    required String task,
    required String notes,
  }) async {
    final db = await DBService.database;
    final id = const Uuid().v4();

    final maintenance = Maintenance(
      id: id,
      machineId: machineId,
      task: task,
      status: "DONE",
      notes: notes,
      synced: 0,
    );

    await db.insert('maintenance', maintenance.toMap());
    maintenanceList.add(maintenance);
    notifyListeners();
  }

  Future<void> loadMaintenance(String machineId) async {
    final db = await DBService.database;

    final result = await db.query(
      'maintenance',
      where: 'machineId = ?',
      whereArgs: [machineId],
    );

    maintenanceList = result
        .map(
          (e) =>
          Maintenance(
            id: e['id'] as String,
            machineId: e['machineId'] as String,
            task: e['task'] as String,
            status: e['status'] as String,
            notes: e['notes'] as String,
            synced: e['synced'] as int,
          ),
    )
        .toList();

    notifyListeners();
  }


  Future<void> loadPendingDowntime() async {
    final db = await DBService.database;

    final result =
    await db.query('downtime', where: 'synced = ?', whereArgs: [0]);

    pendingDowntime = result.map((e) =>
        Downtime(
          id: e['id'] as String,
          machineId: e['machineId'] as String,
          reason: e['reason'] as String,
          startTime: e['startTime'] as String,
          endTime: e['endTime'] as String?,
          synced: e['synced'] as int,
        )).toList();

    notifyListeners();
  }


  Future<void> tryAutoSync() async {
    final hasNet = await SyncService.hasInternet();

    if (!hasNet) return;

    // Simulate sync
    await SyncService.syncPendingData();

    // Reload local data
    await loadPendingDowntime();

    // Reload maintenance list (all machines)
    final db = await DBService.database;
    final result = await db.query('maintenance');

    maintenanceList = result.map((e) => Maintenance(
      id: e['id'] as String,
      machineId: e['machineId'] as String,
      task: e['task'] as String,
      status: e['status'] as String,
      notes: e['notes'] as String,
      synced: e['synced'] as int,
    )).toList();

    notifyListeners();
  }

}
