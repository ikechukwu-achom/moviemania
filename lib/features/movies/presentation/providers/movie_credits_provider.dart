import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/cast_member.dart';
import '../../domain/entities/crew_member.dart';
import '../../data/providers/movie_providers.dart';

part 'movie_credits_provider.g.dart';

/// Movie credits provider with Family
///
/// Returns a record: (cast: List<CastMember>, crew: List<CrewMember>)
@riverpod
class MovieCredits extends _$MovieCredits {
  @override
  Future<({List<CastMember> cast, List<CrewMember> crew})> build(
      int movieId,
      ) async {
    final useCase = ref.read(getMovieCreditsProvider);
    final result = await useCase(movieId);

    return result.fold(
          (failure) => throw Exception(failure.message),
          (credits) => credits,
    );
  }

  Future<void> refresh() async {
    final movieId = state.value?.cast.firstOrNull?.id;
    if (movieId == null) return;

    state = const AsyncLoading();

    final useCase = ref.read(getMovieCreditsProvider);
    final result = await useCase(movieId);

    state = result.fold(
          (failure) => AsyncError(Exception(failure.message), StackTrace.current),
          (credits) => AsyncData(credits),
    );
  }
}
