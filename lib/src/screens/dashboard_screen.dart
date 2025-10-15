import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(child: Text('KosManager', style: TextStyle(fontSize: 20))),
            ListTile(title: const Text('Dashboard'), onTap: () => Navigator.pop(context)),
            ListTile(title: const Text('Kamar'), onTap: () => Navigator.pushNamed(context, '/rooms')),
            ListTile(title: const Text('Penyewa'), onTap: () => Navigator.pushNamed(context, '/tenants')),
            ListTile(title: const Text('Pembayaran'), onTap: () => Navigator.pushNamed(context, '/payments')),
            ListTile(title: const Text('Maintenance'), onTap: () => Navigator.pushNamed(context, '/maintenance')),
            ListTile(title: const Text('Logout'), onTap: () => Navigator.pushReplacementNamed(context, '/login')),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Halo, ${appState.currentUser?.name ?? "Pengguna"}', style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _StatCard(title: 'Total Kamar', value: appState.totalRooms.toString())),
                const SizedBox(width: 12),
                Expanded(child: _StatCard(title: 'Penyewa Aktif', value: appState.activeTenants.toString())),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _StatCard(title: 'Pembayaran Bulan Ini', value: 'Rp \${appState.paymentsThisMonth.toInt()}')),
                const SizedBox(width: 12),
                Expanded(child: _StatCard(title: 'Maintenance Terbuka', value: appState.openMaintenance.toString())),
              ],
            ),
            const SizedBox(height: 20),
            const Text('Menu Utama', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton.icon(onPressed: () => Navigator.pushNamed(context, '/rooms'), icon: const Icon(Icons.meeting_room), label: const Text('Kamar')),
                ElevatedButton.icon(onPressed: () => Navigator.pushNamed(context, '/tenants'), icon: const Icon(Icons.people), label: const Text('Penyewa')),
                ElevatedButton.icon(onPressed: () => Navigator.pushNamed(context, '/payments'), icon: const Icon(Icons.payment), label: const Text('Pembayaran')),
                ElevatedButton.icon(onPressed: () => Navigator.pushNamed(context, '/maintenance'), icon: const Icon(Icons.build), label: const Text('Maintenance')),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  const _StatCard({required this.title, required this.value, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
