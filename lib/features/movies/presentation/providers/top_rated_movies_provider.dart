import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/movie.dart';
import '../../data/providers/movie_providers.dart';

part 'top_rated_movies_provider.g.dart';

@riverpod
class TopRatedMovies extends _$TopRatedMovies {
  int _currentPage = 1;

  @override
  Future<List<Movie>> build() async {
    return _fetchMovies(page: 1);
  }

  Future<List<Movie>> _fetchMovies({required int page}) async {
    final useCase = ref.read(getTopRatedMoviesProvider);
    final result = await useCase(page: page);

    return result.fold(
          (failure) => throw Exception(failure.message),
          (movies) => movies,
    );
  }

  Future<void> refresh() async {
    _currentPage = 1;
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchMovies(page: 1));
  }

  Future<void> loadMore() async {
    if (state.isLoading) return;

    _currentPage++;

    final result = await AsyncValue.guard(
          () => _fetchMovies(page: _currentPage),
    );

    result.when(
      data: (newMovies) {
        final currentMovies = state.value ?? [];
        state = AsyncData([...currentMovies, ...newMovies]);
      },
      loading: () {},
      error: (error, stack) {
        _currentPage--;
        state = AsyncError(error, stack);
      },
    );
  }
}
