import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/machine.dart';
import '../providers/sync_provider.dart';

class DowntimeScreen extends StatefulWidget {
  final Machine machine;

  const DowntimeScreen({super.key, required this.machine});

  @override
  State<DowntimeScreen> createState() => _DowntimeScreenState();
}

class _DowntimeScreenState extends State<DowntimeScreen> {
  String selectedReason = "Power - Grid";

  @override
  Widget build(BuildContext context) {
    final syncProvider = Provider.of<SyncProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Downtime - ${widget.machine.name}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButton<String>(
              value: selectedReason,
              isExpanded: true,
              items: const [
                DropdownMenuItem(
                    value: "Power - Grid", child: Text("Power → Grid")),
                DropdownMenuItem(
                    value: "Power - Internal",
                    child: Text("Power → Internal")),
                DropdownMenuItem(
                    value: "No Order - Planned",
                    child: Text("No Order → Planned")),
                DropdownMenuItem(
                    value: "No Order - Unplanned",
                    child: Text("No Order → Unplanned")),
              ],
              onChanged: (value) {
                setState(() => selectedReason = value!);
              },
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                await syncProvider.addDowntime(
                  machineId: widget.machine.id,
                  reason: selectedReason,
                );

                await syncProvider.loadPendingDowntime();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Downtime saved offline"),
                  ),
                );
              },
              child: const Text("Save"),
            ),

            const SizedBox(height: 30),

            Text(
              "Pending (Offline) Records: ${syncProvider.pendingDowntime.length}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
