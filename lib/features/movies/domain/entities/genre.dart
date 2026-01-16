/// Represents a movie genre
/// 
/// A Genre is the simplest entity in our domain. It's just an ID and a name.
/// Examples: Action (id: 28), Comedy (id: 35), Drama (id: 18)
/// 
/// Why a separate class instead of just a String?
/// - Type safety (can't accidentally pass a genre where a movie is expected)
/// - Can add business logic later (e.g., genre.isAdult, genre.popularityScore)
/// - Explicit domain concept
class Genre {
  final int id;
  final String name;

  const Genre({
    required this.id,
    required this.name,
  });

  /// Equality comparison
  /// Two genres are equal if they have the same ID
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Genre && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() => 'Genre(id: $id, name: $name)';
}
