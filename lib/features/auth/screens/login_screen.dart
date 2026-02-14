import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Login screen — email/password + Google OAuth.
// TODO(jobfolio): Implement auth form, validation, error handling,
// and Google sign-in.
class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jobfolio')),
      body: const Center(
        child: Text('Login Screen — Coming Soon'),
      ),
    );
  }
}
