import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Kanban board view — drag-and-drop jobs between status columns.
///
/// This is the primary job tracking view. Each column represents a
/// `JobStatus` (Saved, Applied, Interviewing, Offer, Rejected, Ghosted).
// TODO(jobfolio): Implement horizontal scrolling columns with
// draggable job cards.
class KanbanScreen extends ConsumerWidget {
  const KanbanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Jobs')),
      body: const Center(
        child: Text('Kanban Board — Coming Soon'),
      ),
    );
  }
}
