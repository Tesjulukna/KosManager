import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class MaintenanceScreen extends StatelessWidget {
  const MaintenanceScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Maintenance')),
      body: ListView.builder(
        itemCount: appState.maintenance.length,
        itemBuilder: (context, index) {
          final m = appState.maintenance[index];
          return ListTile(
            leading: const Icon(Icons.build),
            title: Text(m.description),
            subtitle: Text('Kamar: \${m.roomId} - Dibuka: \${m.openDate.toLocal().toString().split(' ')[0]}'),
          );
        },
      ),
    );
  }
}
