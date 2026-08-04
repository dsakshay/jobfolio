import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// List view — alternative to the Kanban board for browsing jobs.
///
/// Shows all jobs in a scrollable list with filtering and sorting options.
// TODO(jobfolio): Implement list with flutter_slidable swipe actions
// and filters.
class JobListScreen extends ConsumerWidget {
  const JobListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('All Jobs')),
      body: const Center(
        child: Text('Job List — Coming Soon'),
      ),
    );
  }
}
