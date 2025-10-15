import 'package:flutter/foundation.dart';

enum Role { admin, tenant }

class User {
  final String id;
  final String name;
  final String username;
  final String password;
  final Role role;

  User({required this.id, required this.name, required this.username, required this.password, required this.role});
}

class RoomUnit {
  final String id;
  final String number;
  bool isOccupied;
  String? tenantId;

  RoomUnit({required this.id, required this.number, this.isOccupied = false, this.tenantId});
}

class Payment {
  final String id;
  final String tenantId;
  final double amount;
  final int month;
  final int year;
  bool paid;

  Payment({required this.id, required this.tenantId, required this.amount, required this.month, required this.year, this.paid = false});
}

class MaintenanceRequest {
  final String id;
  final String roomId;
  final String description;
  final DateTime openDate;
  bool closed;

  MaintenanceRequest({required this.id, required this.roomId, required this.description, required this.openDate, this.closed = false});
}

class AppState extends ChangeNotifier {
  final List<User> users = [];
  final List<RoomUnit> rooms = [];
  final List<Payment> payments = [];
  final List<MaintenanceRequest> maintenance = [];

  User? currentUser;

  AppState();

  factory AppState.createDemo() {
    final s = AppState();
    s.users.addAll([
      User(id: 'u_admin', name: 'Pemilik Kos', username: 'admin', password: 'admin123', role: Role.admin),
      User(id: 'u_andi', name: 'Andi', username: 'andi', password: 'andi123', role: Role.tenant),
    ]);
    for (var i = 1; i <= 10; i++) {
      final occupied = i % 3 == 0;
      s.rooms.add(RoomUnit(id: 'r_$i', number: 'K\$i', isOccupied: occupied, tenantId: occupied ? 'u_andi' : null));
    }
    final now = DateTime.now();
    s.payments.add(Payment(id: 'p1', tenantId: 'u_andi', amount: 500000, month: now.month, year: now.year, paid: true));
    s.maintenance.add(MaintenanceRequest(id: 'm1', roomId: 'r_3', description: 'Perbaikan lampu', openDate: now));
    return s;
  }

  User? login(String username, String password) {
    try {
      final u = users.firstWhere((e) => e.username == username && e.password == password);
      currentUser = u;
      notifyListeners();
      return u;
    } catch (e) {
      return null;
    }
  }

  int get totalRooms => rooms.length;
  int get activeTenants => rooms.where((r) => r.isOccupied).length;
  double get paymentsThisMonth => payments.where((p) => p.month == DateTime.now().month && p.year == DateTime.now().year).fold(0.0, (a, b) => a + b.amount);
  int get openMaintenance => maintenance.where((m) => !m.closed).length;
}
