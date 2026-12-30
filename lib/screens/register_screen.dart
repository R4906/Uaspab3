import 'package:flutter/material.dart';

import '../services/auth_services.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    final error = await AuthService.register(
        _name.text, _email.text, _password.text);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(error ?? 'Akun dibuat, silakan masuk')),
    );
    if (error == null) Navigator.pop(context);
  }

  Widget _field(
    TextEditingController controller,
    String label,
    String? Function(String) check, {
    bool secret = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        obscureText: secret,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        validator: (v) => check(v ?? ''),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Akun')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _field(_name, 'Nama',
                      (v) => v.trim().isEmpty ? 'Nama wajib diisi' : null),
                  _field(
                      _email,
                      'Email',
                      (v) => RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                              .hasMatch(v.trim())
                          ? null
                          : 'Format email tidak valid'),
                  _field(_password, 'Password',
                      (v) => v.length < 6 ? 'Minimal 6 karakter' : null,
                      secret: true),
                  _field(_confirm, 'Ulangi password',
                      (v) => v != _password.text ? 'Password tidak sama' : null,
                      secret: true),
                  const SizedBox(height: 8),
                  FilledButton(
                      onPressed: _register, child: const Text('Daftar')),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}