import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/machine.dart';
import '../providers/sync_provider.dart';

class MaintenanceScreen extends StatefulWidget {
  final Machine machine;

  const MaintenanceScreen({super.key, required this.machine});

  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  final taskController = TextEditingController();
  final notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Provider.of<SyncProvider>(context, listen: false)
        .loadMaintenance(widget.machine.id);
  }

  @override
  Widget build(BuildContext context) {
    final syncProvider = Provider.of<SyncProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Maintenance - ${widget.machine.name}"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Input fields
            TextField(
              controller: taskController,
              decoration: const InputDecoration(labelText: "Task"),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: notesController,
              decoration: const InputDecoration(labelText: "Notes"),
            ),
            const SizedBox(height: 16),

            // Save button
            ElevatedButton(
              onPressed: () async {
                if (taskController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Task cannot be empty")),
                  );
                  return;
                }

                await syncProvider.addMaintenance(
                  machineId: widget.machine.id,
                  task: taskController.text,
                  notes: notesController.text,
                );

                await syncProvider.loadMaintenance(widget.machine.id);

                taskController.clear();
                notesController.clear();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Maintenance saved offline"),
                  ),
                );
              },
              child: const Text("Save"),
            ),

            const SizedBox(height: 20),
            const Divider(),


            Expanded(
              child: syncProvider.maintenanceList.isEmpty
                  ? const Center(
                child: Text("No maintenance records"),
              )
                  : ListView.builder(
                itemCount: syncProvider.maintenanceList.length,
                itemBuilder: (context, index) {
                  final item = syncProvider.maintenanceList[index];
                  return Card(
                    child: ListTile(
                      title: Text(item.task),
                      subtitle: Text(item.notes),
                      trailing: Text(
                        item.synced == 0 ? "PENDING" : "SYNCED",
                        style: TextStyle(
                          color: item.synced == 0
                              ? Colors.red
                              : Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
