import 'package:flutter/material.dart';
import '../models/machine.dart';
import '../utils/seed_data.dart';

class MachineProvider extends ChangeNotifier {
  List<Machine> _machines = machines;

  List<Machine> get machinesList => _machines;

  void updateStatus(String machineId, String newStatus) {
    final index = _machines.indexWhere((m) => m.id == machineId);
    if (index != -1) {
      _machines[index] = Machine(
        id: _machines[index].id,
        name: _machines[index].name,
        status: newStatus,
      );
      notifyListeners();
    }
  }
}
