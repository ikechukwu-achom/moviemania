import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/movie.dart';
import '../../data/providers/movie_providers.dart';

part 'popular_movies_provider.g.dart';

/// State provider for popular movies
///
/// This provider:
/// - Fetches popular movies on first build
/// - Exposes loading/error/data states
/// - Provides methods to refresh or load more pages
///
/// AsyncNotifier<T> where T is the data type (List<Movie>)
///
/// State lifecycle:
/// 1. Initial: AsyncLoading
/// 2. Success: AsyncData(movies)
/// 3. Error: AsyncError(failure)
@riverpod
class PopularMovies extends _$PopularMovies {
  /// Current page (for pagination)
  int _currentPage = 1;

  /// Build method runs automatically when provider is first accessed
  ///
  /// This is like initState for Riverpod - runs once on creation.
  /// Return value becomes the initial state.
  @override
  Future<List<Movie>> build() async {
    // Fetch initial page
    return _fetchMovies(page: 1);
  }

  /// Fetch movies for a specific page
  Future<List<Movie>> _fetchMovies({required int page}) async {
    // Get the use case from dependency graph
    final useCase = ref.read(getPopularMoviesProvider);

    // Execute use case
    final result = await useCase(page: page);

    // Handle result with fold
    return result.fold(
      // Left = Error
          (failure) => throw Exception(failure.message),
      // Right = Success
          (movies) => movies,
    );
  }
  /// Refresh the list (pull-to-refresh)
  ///
  /// This method:
  /// 1. Sets state to loading
  /// 2. Fetches page 1
  /// 3. Updates state with result
  Future<void> refresh() async {
    // Reset to page 1
    _currentPage = 1;

    // Set loading state (shows loading indicator)
    state = const AsyncLoading();

    // Fetch with error handling
    state = await AsyncValue.guard(() => _fetchMovies(page: 1));
  }

  /// Load next page (pagination)
  ///
  /// This appends new movies to existing list
  Future<void> loadMore() async {
    // Don't load if already loading or in error state
    if (state.isLoading) return;

    // Increment page
    _currentPage++;

    // Fetch next page
    final result = await AsyncValue.guard(
          () => _fetchMovies(page: _currentPage),
    );

    // Update state by appending new movies
    result.when(
      data: (newMovies) {
        // Get current movies
        final currentMovies = state.value ?? [];

        // Append new movies
        state = AsyncData([...currentMovies, ...newMovies]);
      },
      loading: () {
        // Keep existing data while loading more
        // This prevents the list from disappearing
      },
      error: (error, stack) {
        // Decrement page on error (so retry works)
        _currentPage--;
        state = AsyncError(error, stack);
      },
    );
  }
}

