import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/utils/image_url_builder.dart';
import '../providers/movie_details_provider.dart';
import '../providers/movie_credits_provider.dart';
import '../widgets/error_view.dart';
import '../widgets/cast_list.dart';

/// Movie details page showing complete movie information
///
/// This page:
/// - Displays movie poster and backdrop
/// - Shows title, rating, runtime, genres
/// - Shows overview
/// - Lists cast members
///
/// Uses Family providers (movieDetailsProvider(id))
class MovieDetailsPage extends ConsumerWidget {
  final int movieId;

  const MovieDetailsPage({
    super.key,
    required this.movieId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the movie details provider for this specific movie ID
    final detailsAsync = ref.watch(movieDetailsProviderzProvider(movieId));

    return Scaffold(
      body: detailsAsync.when(
        loading: () => _buildLoadingState(),
        error: (error, stack) => _buildErrorState(context, ref, error),
        data: (details) => _buildContent(context, ref, details),
      ),
    );
  }

  /// Loading state
  Widget _buildLoadingState() {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }

  /// Error state
  Widget _buildErrorState(BuildContext context, WidgetRef ref, Object error) {
    return Scaffold(
      appBar: AppBar(),
      body: ErrorView(
        message: error.toString(),
        onRetry: () {
          ref.read(movieDetailsProviderzProvider(movieId).notifier).refresh();
        },
      ),
    );
  }

  /// Success state with data
  Widget _buildContent(
      BuildContext context,
      WidgetRef ref,
      dynamic details, // MovieDetails entity
      ) {
    return CustomScrollView(
      slivers: [
        // App bar with backdrop image
        _buildAppBar(context, details),

        // Content
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // Title and rating
              _buildHeader(context, details),

              const SizedBox(height: 16),

              // Metadata (runtime, year, genres)
              _buildMetadata(context, details),

              const SizedBox(height: 24),

              // Overview
              _buildOverview(context, details),

              const SizedBox(height: 24),

              // Cast
              _buildCastSection(ref),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }

  /// Build app bar with backdrop
  Widget _buildAppBar(BuildContext context, dynamic details) {
    final backdropUrl = ImageUrlBuilder.backdrop(details.backdropPath);

    return SliverAppBar(
      expandedHeight: 250,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: backdropUrl != null
            ? Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: backdropUrl,
              fit: BoxFit.cover,
            ),
            // Gradient overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.7),
                  ],
                ),
              ),
            ),
          ],
        )
            : Container(color: Colors.grey[900]),
      ),
    );
  }

  /// Build title and rating
  Widget _buildHeader(BuildContext context, dynamic details) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            details.title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          // Tagline
          if (details.tagline != null && details.tagline!.isNotEmpty)
            Text(
              details.tagline!,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontStyle: FontStyle.italic,
                color: Colors.grey[400],
              ),
            ),

          const SizedBox(height: 12),

          // Rating
          Row(
            children: [
              const Icon(Icons.star_rounded, color: Colors.amber, size: 24),
              const SizedBox(width: 4),
              Text(
                details.formattedRating,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '/ 10',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[400],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '(${details.formattedVoteCount})',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[400],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Build metadata chips
  Widget _buildMetadata(BuildContext context, dynamic details) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          // Year
          if (details.releaseYear != null)
            Chip(
              label: Text(details.releaseYear!),
              avatar: const Icon(Icons.calendar_today, size: 16),
            ),

          // Runtime
          Chip(
            label: Text(details.formattedRuntime),
            avatar: const Icon(Icons.access_time, size: 16),
          ),

          // Genres
          ...details.genres.map((genre) => Chip(label: Text(genre.name))),
        ],
      ),
    );
  }

  /// Build overview section
  Widget _buildOverview(BuildContext context, dynamic details) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Overview',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            details.overview,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  /// Build cast section
  Widget _buildCastSection(WidgetRef ref) {
    final creditsAsync = ref.watch(movieCreditsProvider(movieId));

    return creditsAsync.when(
      loading: () => const SizedBox.shrink(),
      error: (error, stack) => const SizedBox.shrink(),
      data: (credits) => CastList(cast: credits.cast),
    );
  }
}
