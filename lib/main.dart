import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'features/movies/presentation/pages/home_page.dart';

/// App entry point
///
/// ProviderScope is required at the root to enable Riverpod.
/// It acts as a container for all providers in the app.
///
/// Why ProviderScope?
/// - Initializes Riverpod
/// - Manages provider lifecycle
/// - Allows provider overrides (useful for testing)
void main() {
  runApp(
    // Wrap the entire app with ProviderScope
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cinephile',
      debugShowCheckedModeBanner: false,

      /// Theme configuration
      theme: ThemeData(
        // Use Material 3 design
        useMaterial3: true,

        // Color scheme
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),

        // AppBar theme
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),

        // Card theme (for movie cards)
        // cardTheme: CardTheme(
        //   clipBehavior: Clip.antiAlias,
        //   shape: RoundedRectangleBorder(
        //     borderRadius: BorderRadius.circular(12),
        //   ),
        // ),
      ),

      // Start at home page
      home: const HomePage(),
    );
  }
}
