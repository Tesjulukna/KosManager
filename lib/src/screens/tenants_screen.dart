import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class TenantsScreen extends StatelessWidget {
  const TenantsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final tenants = appState.users.where((u) => u.role == Role.tenant).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Penyewa')),
      body: ListView.builder(
        itemCount: tenants.length,
        itemBuilder: (context, index) {
          final t = tenants[index];
          return ListTile(
            leading: const Icon(Icons.person),
            title: Text(t.name),
            subtitle: Text(t.username),
          );
        },
      ),
    );
  }

}
