import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _userController = TextEditingController();
  final _passController = TextEditingController();
  String _message = '';

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context, listen: false);

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(controller: _userController, decoration: const InputDecoration(labelText: 'Username')),
            const SizedBox(height: 12),
            TextField(controller: _passController, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final u = appState.login(_userController.text.trim(), _passController.text.trim());
                if (u != null) {
                  setState(() { _message = 'Login berhasil sebagai \${u.name}'; });
                  Navigator.pushReplacementNamed(context, '/dashboard');
                } else {
                  setState(() { _message = 'Username atau password salah'; });
                }
              },
              child: const Text('Login'),
            ),
            const SizedBox(height: 12),
            Text(_message, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 24),
            const Text('Demo accounts: admin/admin123, andi/andi123', style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
