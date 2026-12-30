import 'package:flutter/material.dart';
import 'package:flutter_cinemate_2627_xx/services/auth_services.dart';

import '../services/auth_services.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  bool _loading = true;
  String? _userName;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final name = await AuthService.currentUserName();
    if (!mounted) return;
    setState(() {
      _userName = name;
      _loading = false;
    });
  }

  Future<void> _logout() async {
    await AuthService.logout();
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    final name = _userName;
    if (name == null) return LoginScreen(onLoggedIn: _refresh);
    return HomeScreen(userName: name, onLogout: _logout);
  }
}