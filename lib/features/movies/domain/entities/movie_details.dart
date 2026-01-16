import 'package:moviemania/features/movies/domain/entities/genre.dart';

/// Represents complete movie information for detail views
/// 
/// This entity contains ALL information about a movie, including
/// fields that are expensive to fetch or only needed on detail pages.
/// 
/// Use Movie for lists, use MovieDetails for detail pages.
/// 
/// The distinction follows the "Single Responsibility Principle":
/// - Movie's job: Be lightweight for efficient list rendering
/// - MovieDetails' job: Provide complete info for detail pages
class MovieDetails {
  final int id;
  final String title;
  final String overview;
  final double voteAverage;
  final int voteCount;
  final String releaseDate;

  /// Runtime in minutes (e.g., 142 for a 2h 22m movie)
  /// Null if runtime is unknown
  final int? runtime;

  final String? posterPath;
  final String? backdropPath;

  /// Short tagline/slogan for the movie
  /// Example: "Fear can hold you prisoner. Hope can set you free."
  final String? tagline;

  /// Full Genre objects (not just IDs like in Movie)
  /// We can display genre names in the UI
  final List<Genre> genres;

  /// Production budget in USD
  /// Null if not disclosed
  final int? budget;

  /// Box office revenue in USD
  /// Null if not available
  final int? revenue;

  /// Release status: "Released", "Post Production", "Rumored", etc.
  final String? status;

  /// Original language code (e.g., "en", "ja", "fr")
  final String? originalLanguage;

  /// Homepage URL for the movie
  final String? homepage;

  const MovieDetails({
    required this.id,
    required this.title,
    required this.overview,
    required this.voteAverage,
    required this.voteCount,
    required this.releaseDate,
    this.runtime,
    this.posterPath,
    this.backdropPath,
    this.tagline,
    required this.genres,
    this.budget,
    this.revenue,
    this.status,
    this.originalLanguage,
    this.homepage,
  });

  /// Format runtime as "2h 22m"
  /// Returns "N/A" if runtime is null
  String get formattedRuntime {
    if (runtime == null) return 'N/A';
    final hours = runtime! ~/ 60;
    final minutes = runtime! % 60;
    return '${hours}h ${minutes}m';
  }

  /// Get release year
  String? get releaseYear {
    if (releaseDate.isEmpty) return null;
    try {
      return releaseDate.split('-').first;
    } catch (e) {
      return null;
    }
  }

  /// Format rating as "7.8"
  String get formattedRating {
    return voteAverage.toStringAsFixed(1);
  }

  /// Format vote count as "5.2K" or "1.3M"
  String get formattedVoteCount {
    if (voteCount < 1000) return voteCount.toString();
    if (voteCount < 1000000) {
      return '${(voteCount / 1000).toStringAsFixed(1)}K';
    }
    return '${(voteCount / 1000000).toStringAsFixed(1)}M';
  }

  /// Format budget as "$150M" or "$1.5B"
  String get formattedBudget {
    if (budget == null || budget == 0) return 'N/A';
    if (budget! < 1000000) {
      return '\$${(budget! / 1000).toStringAsFixed(0)}K';
    }
    if (budget! < 1000000000) {
      return '\$${(budget! / 1000000).toStringAsFixed(1)}M';
    }
    return '\$${(budget! / 1000000000).toStringAsFixed(2)}B';
  }

  /// Format revenue as "$500M" or "$1.2B"
  String get formattedRevenue {
    if (revenue == null || revenue == 0) return 'N/A';
    if (revenue! < 1000000) {
      return '\$${(revenue! / 1000).toStringAsFixed(0)}K';
    }
    if (revenue! < 1000000000) {
      return '\$${(revenue! / 1000000).toStringAsFixed(1)}M';
    }
    return '\$${(revenue! / 1000000000).toStringAsFixed(2)}B';
  }

  /// Get comma-separated genre names (e.g., "Action, Adventure, Sci-Fi")
  String get genresText {
    if (genres.isEmpty) return 'N/A';
    return genres.map((g) => g.name).join(', ');
  }

  /// Check if movie was profitable (revenue > budget)
  bool get wasProfitable {
    if (budget == null || revenue == null) return false;
    return revenue! > budget!;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MovieDetails && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'MovieDetails(id: $id, title: $title)';
}
