import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/movie.dart';
import '../providers/popular_movies_provider.dart';
import '../providers/top_rated_movies_provider.dart';
import 'error_view.dart';
import 'movie_card.dart';

/// Enum to distinguish between different movie list types
enum MovieListType {
  popular,
  topRated,
}

/// Reusable horizontal movie list section
///
/// This widget:
/// - Shows a title
/// - Displays movies in horizontal scroll
/// - Handles loading/error/empty states
/// - Supports different provider types
class MovieListSection extends ConsumerWidget {
  final String title;
  final MovieListType providerType;

  const MovieListSection({
    super.key,
    required this.title,
    required this.providerType,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the appropriate provider based on type
    final moviesAsync = providerType == MovieListType.popular
        ? ref.watch(popularMoviesProvider)
        : ref.watch(topRatedMoviesProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section title
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Movie list with state handling
        SizedBox(
          height: 240, // Fixed height for horizontal scroll
          child: moviesAsync.when(
            /// Loading state
            loading: () => _buildLoadingState(),

            /// Error state
            error: (error, stack) => _buildErrorState(context, error),

            /// Success state with data
            data: (movies) => _buildMovieList(movies),
          ),
        ),
      ],
    );
  }

  /// Build loading skeleton
  Widget _buildLoadingState() {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: 5, // Show 5 skeleton cards
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(right: 12),
          child: Container(
            width: 140,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        );
      },
    );
  }

  /// Build error state
  Widget _buildErrorState(BuildContext context, Object error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ErrorView(
          message: error.toString(),
          onRetry: () {
            // Get the correct notifier based on type
            if (providerType == MovieListType.popular) {
              context.read(popularMoviesProvider.notifier).refresh();
            } else {
              context.read(topRatedMoviesProvider.notifier).refresh();
            }
          },
        ),
      ),
    );
  }

  /// Build movie list
  Widget _buildMovieList(List<Movie> movies) {
    // Handle empty state
    if (movies.isEmpty) {
      return const Center(
        child: Text('No movies found'),
      );
    }

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: movies.length,
      itemBuilder: (context, index) {
        final movie = movies[index];

        return Padding(
          padding: const EdgeInsets.only(right: 12),
          child: MovieCard(movie: movie),
        );
      },
    );
  }
}

/// Extension to access ref from BuildContext
///
/// This is a convenience method to avoid passing ref everywhere
extension ContextX on BuildContext {
  T read<T>(ProviderListenable<T> provider) {
    return ProviderScope.containerOf(this, listen: false).read(provider);
  }
}
