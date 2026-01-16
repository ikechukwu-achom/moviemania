import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/popular_movies_provider.dart';
import '../providers/top_rated_movies_provider.dart';
import '../widgets/movie_list_section.dart';
import '../widgets/error_view.dart';

/// Home page showing popular and top-rated movies
///
/// ConsumerWidget is the base class for widgets that need to
/// read providers. It provides access to `ref` in the build method.
///
/// Alternative: Use Consumer widget for local provider access
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Cinephile',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        actions: [
          // Search button (we'll implement search later)
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Navigate to search page
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Search coming soon!'),
                  duration: Duration(seconds: 1),
                ),
              );
            },
          ),
        ],
      ),

      body: RefreshIndicator(
        /// Pull-to-refresh functionality
        ///
        /// When user pulls down, we refresh both lists
        onRefresh: () async {
          // Refresh both lists in parallel
          await Future.wait([
            ref.read(popularMoviesProvider.notifier).refresh(),
            ref.read(topRatedMoviesProvider.notifier).refresh(),
          ]);
        },
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: const [
            // Popular movies section
            MovieListSection(
              title: '🔥 Popular Now',
              providerType: MovieListType.popular,
            ),

            SizedBox(height: 24),

            // Top rated movies section
            MovieListSection(
              title: '⭐ Top Rated',
              providerType: MovieListType.topRated,
            ),

            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
