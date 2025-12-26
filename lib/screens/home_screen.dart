import 'package:flutter/material.dart';
import 'package:offline_factory_app/screens/report_screen.dart';
import 'package:provider/provider.dart';

import '../utils/seed_data.dart';
import '../providers/sync_provider.dart';
import '../providers/auth_provider.dart';

import 'machine_screen.dart';
import 'alert_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();


    Future.microtask(() {
      Provider.of<SyncProvider>(context, listen: false).tryAutoSync();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              authProvider.logout();
            },
          )
        ],
      ),
      body: ListView(
        children: [


          if (authProvider.role == 'supervisor')
            Card(
              child: ListTile(
                leading: const Icon(Icons.warning, color: Colors.red),
                title: const Text("Alerts"),
                subtitle: const Text("View & acknowledge alerts"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AlertScreen(),
                    ),
                  );
                },
              ),
            ),

          ListTile(
            leading: const Icon(Icons.bar_chart),
            title: const Text("Reports"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ReportScreen()),
              );
            },
          ),


          const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              "Machines",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),


          ...machines.map((machine) {
            return Card(
              child: ListTile(
                title: Text(machine.name),
                subtitle: Text("Status: ${machine.status}"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MachineScreen(machine: machine),
                    ),
                  );
                },
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
