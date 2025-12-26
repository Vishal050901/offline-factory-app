import 'package:flutter/material.dart';
import '../models/machine.dart';
import 'downtime_screen.dart';
import 'maintenance_screen.dart';

class MachineScreen extends StatelessWidget {
  final Machine machine;

  const MachineScreen({super.key, required this.machine});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(machine.name)),
      body: Column(
        children: [
          ListTile(
            title: const Text("Downtime"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DowntimeScreen(machine: machine),
                ),
              );
            },
          ),
          ListTile(
            title: const Text("Maintenance"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MaintenanceScreen(machine: machine),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
