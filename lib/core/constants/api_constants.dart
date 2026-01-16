/// API Configuration Constants
/// 
/// This file contains all API-related constants including base URLs,
/// endpoints, and image configurations. Centralizing these values makes
/// it easy to update them and prevents typos throughout the codebase.
class ApiConstants {
  // Private constructor to prevent instantiation
  ApiConstants._();

  /// TMDB API base URL
  /// All API requests will be prefixed with this URL
  static const String baseUrl = 'https://api.themoviedb.org/3';

  /// Your TMDB API key
  /// TODO: Replace with your actual API key from TMDB
  /// Get your key at: https://www.themoviedb.org/settings/api
  static const String apiKey = 'b604810bc05c9adb2454cb3bcf5811ce';

  /// Base URL for movie poster images
  /// TMDB hosts images on a separate CDN
  static const String imageBaseUrl = 'https://image.tmdb.org/t/p/';

  /// Image size configurations
  /// TMDB offers multiple image sizes - we use these for optimization
  static const String posterSize = 'w500';  // 500px wide posters
  static const String backdropSize = 'w780';  // 780px wide backdrops
  static const String profileSize = 'w185';  // 185px wide actor photos
  static const String originalSize = 'original';  // Full resolution

  /// API Endpoints
  /// These are the paths we'll append to baseUrl
  static const String popularMoviesEndpoint = '/movie/popular';
  static const String topRatedMoviesEndpoint = '/movie/top_rated';
  static const String movieDetailsEndpoint = '/movie';  // Append /{id}
  static const String movieCreditsEndpoint = '/credits';  // Append to movie/{id}/credits
  static const String searchMoviesEndpoint = '/search/movie';
  static const String genresEndpoint = '/genre/movie/list';

  /// Helper method to build complete image URLs
  /// 
  /// Example usage:
  /// ```dart
  /// final url = ApiConstants.getImageUrl('/abc123.jpg', ImageSize.poster);
  /// // Returns: https://image.tmdb.org/t/p/w500/abc123.jpg
  /// ```
  static String getImageUrl(String? path, String size) {
    if (path == null || path.isEmpty) return '';
    return '$imageBaseUrl$size$path';
  }

  /// Build poster URL (convenience method)
  static String getPosterUrl(String? path) {
    return getImageUrl(path, posterSize);
  }

  /// Build backdrop URL (convenience method)
  static String getBackdropUrl(String? path) {
    return getImageUrl(path, backdropSize);
  }

  /// Build profile photo URL (convenience method)
  static String getProfileUrl(String? path) {
    return getImageUrl(path, profileSize);
  }
}
