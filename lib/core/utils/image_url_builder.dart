import '../constants/api_constants.dart';

/// Utility class for building TMDB image URLs
/// 
/// TMDB returns only the image path (e.g., "/abc123.jpg").
/// We need to combine it with the base URL and size to get the complete URL.
/// 
/// This utility provides a clean API for building these URLs throughout the app.
class ImageUrlBuilder {
  ImageUrlBuilder._();

  /// Build a poster URL (500px width - good for movie cards)
  static String? poster(String? path) {
    if (path == null || path.isEmpty) return null;
    return ApiConstants.getPosterUrl(path);
  }

  /// Build a backdrop URL (780px width - good for detail page headers)
  static String? backdrop(String? path) {
    if (path == null || path.isEmpty) return null;
    return ApiConstants.getBackdropUrl(path);
  }

  /// Build a profile photo URL (185px width - good for actor thumbnails)
  static String? profile(String? path) {
    if (path == null || path.isEmpty) return null;
    return ApiConstants.getProfileUrl(path);
  }

  /// Build a custom size URL (for special cases)
  static String? custom(String? path, String size) {
    if (path == null || path.isEmpty) return null;
    return ApiConstants.getImageUrl(path, size);
  }

  /// Get original (full resolution) image
  static String? original(String? path) {
    if (path == null || path.isEmpty) return null;
    return ApiConstants.getImageUrl(path, ApiConstants.originalSize);
  }
}
