import 'package:dio/dio.dart';
import '../models/movie_model.dart';
import '../models/movie_details_model.dart';
import '../models/movie_response.dart';
import '../models/credits_response.dart';

/// Remote data source for movie-related API calls
///
/// This class is responsible for making HTTP requests to TMDB API
/// and returning raw data models (no domain entities here).
///
/// Why an abstract class?
/// - Allows for multiple implementations (production, mock, testing)
/// - Follows Interface Segregation Principle
/// - Makes testing easier
abstract class MovieRemoteDataSource {
  /// Fetch popular movies from API
  /// @throws DioException on network errors
  Future<MovieResponse> getPopularMovies({int page = 1});

  /// Fetch top-rated movies from API
  Future<MovieResponse> getTopRatedMovies({int page = 1});

  /// Fetch movie details from API
  Future<MovieDetailsModel> getMovieDetails(int id);

  /// Fetch movie credits (cast + crew) from API
  Future<CreditsResponse> getMovieCredits(int id);

  /// Search movies from API
  Future<MovieResponse> searchMovies({
    required String query,
    int page = 1,
  });
}

/// Implementation of MovieRemoteDataSource using Dio
class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final Dio dio;

  const MovieRemoteDataSourceImpl(this.dio);

  @override
  Future<MovieResponse> getPopularMovies({int page = 1}) async {
    try {
      // Make GET request
      final response = await dio.get(
        '/movie/popular',
        queryParameters: {'page': page},
      );

      // Parse JSON → MovieResponse
      return MovieResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      // Let DioException bubble up - repository will handle it
      throw e;
    } catch (e) {
      // Unexpected errors (JSON parsing, etc.)
      throw DioException(
        requestOptions: RequestOptions(path: '/movie/popular'),
        error: e,
        type: DioExceptionType.unknown,
      );
    }
  }

  @override
  Future<MovieResponse> getTopRatedMovies({int page = 1}) async {
    try {
      final response = await dio.get(
        '/movie/top_rated',
        queryParameters: {'page': page},
      );

      return MovieResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: '/movie/top_rated'),
        error: e,
        type: DioExceptionType.unknown,
      );
    }
  }

  @override
  Future<MovieDetailsModel> getMovieDetails(int id) async {
    try {
      final response = await dio.get('/movie/$id');

      return MovieDetailsModel.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: '/movie/$id'),
        error: e,
        type: DioExceptionType.unknown,
      );
    }
  }

  @override
  Future<CreditsResponse> getMovieCredits(int id) async {
    try {
      final response = await dio.get('/movie/$id/credits');

      return CreditsResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: '/movie/$id/credits'),
        error: e,
        type: DioExceptionType.unknown,
      );
    }
  }

  @override
  Future<MovieResponse> searchMovies({
    required String query,
    int page = 1,
  }) async {
    try {
      final response = await dio.get(
        '/search/movie',
        queryParameters: {
          'query': query,
          'page': page,
        },
      );

      return MovieResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException {
      rethrow;
    } catch (e) {
      throw DioException(
        requestOptions: RequestOptions(path: '/search/movie'),
        error: e,
        type: DioExceptionType.unknown,
      );
    }
  }
}
