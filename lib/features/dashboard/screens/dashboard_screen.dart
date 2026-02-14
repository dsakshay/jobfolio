import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Dashboard — the home screen showing job search stats at a glance.
///
/// Displays: total jobs tracked, applications sent, interviews scheduled,
/// response rate, and recent activity.
// TODO(jobfolio): Implement stat cards, charts, and recent activity feed.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: const Center(
        child: Text('Dashboard — Coming Soon'),
      ),
    );
  }
}
