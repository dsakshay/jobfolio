import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jobfolio/app/app.dart';
import 'package:jobfolio/shared/constants/supabase_constants.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// App entry point.
///
/// Initializes Supabase, then launches the app wrapped in Riverpod's
/// ProviderScope for state management.
Future<void> main() async {
  // Required before calling any async code in main()
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the Supabase client — must complete before the app starts.
  // Replace the placeholder values in SupabaseConstants with your actual
  // project credentials from the Supabase dashboard (Settings > API).
  await Supabase.initialize(
    url: SupabaseConstants.supabaseUrl,
    anonKey: SupabaseConstants.supabaseAnonKey,
  );

  // ProviderScope is the root of all Riverpod providers.
  // It must wrap the entire app so that providers are accessible everywhere.
  runApp(
    const ProviderScope(
      child: JobfolioApp(),
    ),
  );
}
