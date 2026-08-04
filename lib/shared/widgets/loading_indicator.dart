import 'package:flutter/material.dart';

/// A centered loading spinner used throughout the app.
///
/// Keeps the loading state consistent and easy to swap out later
/// (e.g., for a branded animation).
class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}
