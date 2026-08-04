import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Documents screen — manage resumes and cover letters.
///
/// Lists all uploaded documents with type badges (Resume, Cover Letter, Other).
/// Supports PDF upload via file_picker and links to Supabase Storage.
// TODO(jobfolio): Implement document list, upload flow,
// and delete/rename actions.
class DocumentsScreen extends ConsumerWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Documents')),
      body: const Center(
        child: Text('Documents — Coming Soon'),
      ),
    );
  }
}
