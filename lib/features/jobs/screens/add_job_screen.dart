import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Add job screen — form to create a new job application entry.
///
/// Required fields: title, company.
/// Optional fields (progressive disclosure): URL, location, salary range,
/// deadline, notes, contact info.
// TODO(jobfolio): Implement form with validation, status picker,
// and Supabase insert.
class AddJobScreen extends ConsumerWidget {
  const AddJobScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Job')),
      body: const Center(
        child: Text('Add Job Form — Coming Soon'),
      ),
    );
  }
}
