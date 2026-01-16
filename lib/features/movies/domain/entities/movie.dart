/// Represents a movie in list views
/// 
/// This is a lightweight entity optimized for displaying movies in lists
/// (home screen, search results, etc.). It contains only the essential
/// information needed to render a movie card.
/// 
/// For full movie details (runtime, budget, cast, etc.), use MovieDetails.
/// 
/// Why separate Movie and MovieDetails?
/// - Performance: Lists may contain 100+ movies, we don't want to load
///   all the extra data for each one
/// - Network efficiency: Fetching 100 MovieDetails would require 100 API calls
/// - Memory efficiency: Keep objects small when we don't need all the data
class Movie {
  /// Unique identifier from TMDB
  final int id;

  /// Movie title (e.g., "The Shawshank Redemption")
  final String title;

  /// Short plot summary (1-2 sentences)
  final String overview;

  /// Average rating from TMDB users (0.0 - 10.0)
  final double voteAverage;

  /// Release date in ISO 8601 format (e.g., "1994-09-23")
  /// We store as String, not DateTime, because:
  /// - API returns it as String
  /// - We often only display the year
  /// - Easier to serialize/deserialize
  final String releaseDate;

  /// Path to poster image on TMDB CDN (e.g., "/abc123.jpg")
  /// Null if no poster available
  final String? posterPath;

  /// Path to backdrop image on TMDB CDN (e.g., "/xyz789.jpg")
  /// Null if no backdrop available
  final String? backdropPath;

  /// List of genre IDs this movie belongs to
  /// We store IDs instead of full Genre objects for efficiency
  /// Can be resolved to Genre objects using a separate genres repository
  final List<int> genreIds;

  const Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.voteAverage,
    required this.releaseDate,
    this.posterPath,
    this.backdropPath,
    this.genreIds = const [],
  });

  /// Get the release year from the date string
  /// Returns null if date is invalid or empty
  /// 
  /// Example: "1994-09-23" → "1994"
  String? get releaseYear {
    if (releaseDate.isEmpty) return null;
    try {
      return releaseDate.split('-').first;
    } catch (e) {
      return null;
    }
  }

  /// Get formatted rating (e.g., "7.8" instead of "7.8234567")
  String get formattedRating {
    return voteAverage.toStringAsFixed(1);
  }

  /// Check if movie has a poster image
  bool get hasPoster => posterPath != null && posterPath!.isNotEmpty;

  /// Check if movie has a backdrop image
  bool get hasBackdrop => backdropPath != null && backdropPath!.isNotEmpty;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Movie && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Movie(id: $id, title: $title)';
}
