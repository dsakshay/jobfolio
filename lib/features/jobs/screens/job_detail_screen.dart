import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Job detail screen — full view of a single job application.
///
/// Displays all fields: title, company, status, notes, contact info,
/// attached documents, and related reminders. Uses progressive disclosure
/// for optional fields (salary, contact, deadline).
// TODO(jobfolio): Implement full detail layout with edit capability.
class JobDetailScreen extends ConsumerWidget {
  const JobDetailScreen({
    required this.jobId,
    super.key,
  });

  /// The UUID of the job to display, passed via the route parameter.
  final String jobId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Job Details')),
      body: Center(
        child: Text('Job Detail for $jobId — Coming Soon'),
      ),
    );
  }
}
