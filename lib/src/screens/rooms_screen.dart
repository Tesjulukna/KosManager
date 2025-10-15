import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class RoomsScreen extends StatelessWidget {
  const RoomsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Kamar')),
      body: ListView.builder(
        itemCount: appState.rooms.length,
        itemBuilder: (context, index) {
          final r = appState.rooms[index];
          return ListTile(
            leading: const Icon(Icons.meeting_room),
            title: Text(r.number),
            subtitle: Text(r.isOccupied ? 'Terisi' : 'Kosong'),
          );
        },
      ),
    );
  }
}
