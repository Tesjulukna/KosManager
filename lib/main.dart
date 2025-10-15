import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'src/app_state.dart';
import 'src/screens/login_screen.dart';
import 'src/screens/dashboard_screen.dart';
import 'src/screens/rooms_screen.dart';
import 'src/screens/tenants_screen.dart';
import 'src/screens/payments_screen.dart';
import 'src/screens/maintenance_screen.dart';

void main() {
  runApp(const KosApp());
}

class KosApp extends StatelessWidget {
  const KosApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState.createDemo(),
      child: Builder(builder: (context) {
        final theme = ThemeData(
          useMaterial3: true,
          colorSchemeSeed: const Color(0xFF1565C0),
        );
        return MaterialApp(
          title: 'KosManager',
          theme: theme,
          initialRoute: '/login',
          routes: {
            '/login': (_) => const LoginScreen(),
            '/dashboard': (_) => const DashboardScreen(),
            '/rooms': (_) => const RoomsScreen(),
            '/tenants': (_) => const TenantsScreen(),
            '/payments': (_) => const PaymentsScreen(),
            '/maintenance': (_) => const MaintenanceScreen(),
          },
        );
      }),
    );
  }
}
