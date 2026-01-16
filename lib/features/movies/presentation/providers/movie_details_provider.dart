import 'package:moviemania/features/movies/domain/entities/movie_details.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/providers/movie_providers.dart';

part 'movie_details_provider.g.dart';

/// Movie details provider with Family
///
/// Family providers create a separate provider instance for each parameter.
///
/// Example:
/// - movieDetailsProvider(123) → Provider for movie ID 123
/// - movieDetailsProvider(456) → Provider for movie ID 456
///
/// Each ID gets its own:
/// - State
/// - Cache
/// - Lifecycle
///
/// This is perfect for detail pages where each movie has unique data.
@riverpod
class MovieDetailsProviderz extends _$MovieDetailsProviderz {
  /// The movie ID is passed as a parameter to build()
  ///
  /// Riverpod automatically makes this a family provider
  @override
  Future<MovieDetails> build(int movieId) async {
    // Fetch details for this specific movie
    final useCase = ref.read(getMovieDetailsProvider);
    final result = await useCase(movieId);

    return result.fold(
          (failure) => throw Exception(failure.message),
          (details) => details,
    );
  }

  /// Refresh this movie's details
  Future<void> refresh() async {
    //movieId is available from build() parameter
    final movieId = state.value?.id;
    if (movieId == null) return;

    state = const AsyncLoading();

    final useCase = ref.read(getMovieDetailsProvider);
    final result = await useCase(movieId);

    state = result.fold(
          (failure) => AsyncError(Exception(failure.message), StackTrace.current),
          (details) => AsyncData(details),
    );
  }
}
