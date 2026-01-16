/// Represents an actor/actress in a movie's cast
/// 
/// Cast members are ordered by importance (order field).
/// Lower order numbers = more important roles.
class CastMember {
  /// Actor's unique ID in TMDB
  final int id;

  /// Actor's real name (e.g., "Tom Hanks")
  final String name;

  /// Character name in the movie (e.g., "Forrest Gump")
  final String character;

  /// Path to actor's profile photo (e.g., "/abc123.jpg")
  /// Null if no photo available
  final String? profilePath;

  /// Order of importance (0 = lead role, higher = supporting roles)
  /// Used for sorting cast members
  final int order;

  const CastMember({
    required this.id,
    required this.name,
    required this.character,
    this.profilePath,
    required this.order,
  });

  /// Check if actor has a profile photo
  bool get hasProfile => profilePath != null && profilePath!.isNotEmpty;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CastMember && other.id == id && other.order == order;
  }

  @override
  int get hashCode => Object.hash(id, order);

  @override
  String toString() => 'CastMember(name: $name, character: $character)';
}
