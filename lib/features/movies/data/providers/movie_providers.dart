import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/providers/dio_provider.dart';
import '../../domain/repositories/movie_repository.dart';
import '../../domain/usecases/get_popular_movies.dart';
import '../../domain/usecases/get_top_rated_movies.dart';
import '../../domain/usecases/get_movie_details.dart';
import '../../domain/usecases/get_movie_credits.dart';
import '../../domain/usecases/search_movies.dart';
import '../datasources/movie_remote_datasource.dart';
import '../repositories/movie_repository_impl.dart';

part 'movie_providers.g.dart';

// ============================================================================
// DATA LAYER PROVIDERS
// ============================================================================

/// Provides the remote data source
///
/// Dependencies:
/// - Dio (from dioProvider)
///
/// Riverpod automatically:
/// 1. Calls dioProvider to get Dio instance
/// 2. Passes it to MovieRemoteDataSourceImpl
/// 3. Caches the result
@riverpod
MovieRemoteDataSource movieRemoteDataSource(Ref ref) {
  final dio = ref.watch(dioProvider);
  return MovieRemoteDataSourceImpl(dio);
}

/// Provides the repository implementation
///
/// Dependencies:
/// - MovieRemoteDataSource (from movieRemoteDataSourceProvider)
///
/// The domain layer depends on MovieRepository interface,
/// but we provide the concrete implementation here.
@riverpod
MovieRepository movieRepository(Ref ref) {
  final remoteDataSource = ref.watch(movieRemoteDataSourceProvider);
  return MovieRepositoryImpl(remoteDataSource);
}

// ============================================================================
// DOMAIN LAYER PROVIDERS (Use Cases)
// ============================================================================

/// Provides GetPopularMovies use case
///
/// Dependencies:
/// - MovieRepository (from movieRepositoryProvider)
@riverpod
GetPopularMovies getPopularMovies(Ref ref) {
  final repository = ref.watch(movieRepositoryProvider);
  return GetPopularMovies(repository);
}

/// Provides GetTopRatedMovies use case
@riverpod
GetTopRatedMovies getTopRatedMovies(Ref ref) {
  final repository = ref.watch(movieRepositoryProvider);
  return GetTopRatedMovies(repository);
}

/// Provides GetMovieDetails use case
@riverpod
GetMovieDetails getMovieDetails(Ref ref) {
  final repository = ref.watch(movieRepositoryProvider);
  return GetMovieDetails(repository);
}

/// Provides GetMovieCredits use case
@riverpod
GetMovieCredits getMovieCredits(Ref ref) {
  final repository = ref.watch(movieRepositoryProvider);
  return GetMovieCredits(repository);
}

/// Provides SearchMovies use case
@riverpod
SearchMovies searchMovies(Ref ref) {
  final repository = ref.watch(movieRepositoryProvider);
  return SearchMovies(repository);
}
