import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Pembayaran')),
      body: ListView.builder(
        itemCount: appState.payments.length,
        itemBuilder: (context, index) {
          final p = appState.payments[index];
          return ListTile(
            leading: const Icon(Icons.payment),
            title: Text('Rp \${p.amount.toInt()}'),
           subtitle: Text('Bulan: ${p.month}/${p.year} - ${p.paid ? "Lunas" : "Belum"}'),

          );
        },
      ),
    );
  }
}
