import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Sign-up screen — create a new account with email/password.
// TODO(jobfolio): Implement registration form, validation,
// and Supabase auth.
class SignupScreen extends ConsumerWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: const Center(
        child: Text('Sign Up Screen — Coming Soon'),
      ),
    );
  }
}
