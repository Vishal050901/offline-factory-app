import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/db_service.dart';
import '../providers/auth_provider.dart';

class AlertScreen extends StatefulWidget {
  const AlertScreen({super.key});

  @override
  State<AlertScreen> createState() => _AlertScreenState();
}

class _AlertScreenState extends State<AlertScreen> {
  List<Map<String, dynamic>> alerts = [];

  Future<void> loadAlerts() async {
    final db = await DBService.database;
    alerts = await db.query('alerts', orderBy: 'timestamp DESC');
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    loadAlerts();
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Alerts")),
      body: alerts.isEmpty
          ? const Center(child: Text("No alerts"))
          : ListView.builder(
        itemCount: alerts.length,
        itemBuilder: (_, index) {
          final a = alerts[index];
          return Card(
            child: ListTile(
              title: Text(a['message']),
              subtitle: Text(
                "Machine: ${a['machineId']} | ${a['severity']}",
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (a['status'] == 'CREATED')
                    IconButton(
                      icon: const Icon(Icons.check),
                      onPressed: () async {
                        final db = await DBService.database;
                        await db.update(
                          'alerts',
                          {
                            'status': 'ACK',
                            'actedBy': auth.email,
                          },
                          where: 'id = ?',
                          whereArgs: [a['id']],
                        );
                        loadAlerts();
                      },
                    ),
                  if (a['status'] == 'ACK')
                    IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () async {
                        final db = await DBService.database;
                        await db.update(
                          'alerts',
                          {
                            'status': 'CLEARED',
                            'actedBy': auth.email,
                          },
                          where: 'id = ?',
                          whereArgs: [a['id']],
                        );
                        loadAlerts();
                      },
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
