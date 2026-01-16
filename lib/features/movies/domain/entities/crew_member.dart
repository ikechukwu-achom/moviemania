/// Represents a crew member (director, writer, producer, etc.)
/// 
/// Crew members work behind the scenes. Unlike cast, they don't
/// have an "order" field because crew roles are categorical
/// (you're either the director or you're not).
class CrewMember {
  /// Crew member's unique ID in TMDB
  final int id;

  /// Person's name (e.g., "Christopher Nolan")
  final String name;

  /// Specific job (e.g., "Director", "Screenplay", "Producer")
  final String job;

  /// Department (e.g., "Directing", "Writing", "Production")
  /// Used for grouping crew members
  final String department;

  /// Path to profile photo
  final String? profilePath;

  const CrewMember({
    required this.id,
    required this.name,
    required this.job,
    required this.department,
    this.profilePath,
  });

  /// Check if this crew member is a director
  bool get isDirector => job.toLowerCase() == 'director';

  /// Check if this crew member is a writer
  bool get isWriter =>
      job.toLowerCase().contains('writer') ||
      job.toLowerCase().contains('screenplay') ||
      job.toLowerCase().contains('story');

  /// Check if crew member has a profile photo
  bool get hasProfile => profilePath != null && profilePath!.isNotEmpty;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CrewMember && other.id == id && other.job == job;
  }

  @override
  int get hashCode => Object.hash(id, job);

  @override
  String toString() => 'CrewMember(name: $name, job: $job)';
}
