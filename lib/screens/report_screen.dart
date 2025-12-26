import 'package:flutter/material.dart';
import '../services/db_service.dart';
import '../utils/seed_data.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  List<Map<String, dynamic>> reports = [];

  @override
  void initState() {
    super.initState();
    loadReports();
  }

  Future<void> loadReports() async {
    final db = await DBService.database;
    reports.clear();

    for (final machine in machines) {
      final downtimeRows = await db.query(
        'downtime',
        where: 'machineId = ?',
        whereArgs: [machine.id],
      );

      final count = downtimeRows.length;

      // Top reason
      final Map<String, int> reasonCount = {};
      for (var row in downtimeRows) {
        final reason = row['reason'] as String;
        reasonCount[reason] = (reasonCount[reason] ?? 0) + 1;
      }

      String topReason = "-";
      if (reasonCount.isNotEmpty) {
        topReason = reasonCount.entries
            .reduce((a, b) => a.value > b.value ? a : b)
            .key;
      }

      reports.add({
        'machine': machine.name,
        'count': count,
        'topReason': topReason,
      });
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Reports"),
      ),
      body: reports.isEmpty
          ? const Center(child: Text("No report data"))
          : ListView.builder(
        itemCount: reports.length,
        itemBuilder: (_, index) {
          final r = reports[index];
          return Card(
            margin: const EdgeInsets.all(12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    r['machine'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text("Downtime count: ${r['count']}"),
                  Text("Top reason: ${r['topReason']}"),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
