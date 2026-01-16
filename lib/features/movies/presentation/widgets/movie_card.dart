import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/utils/image_url_builder.dart';
import '../../domain/entities/movie.dart';
import '../pages/movie_details_page.dart';

/// Card widget displaying a single movie
///
/// Shows:
/// - Poster image
/// - Title
/// - Rating
/// - Release year
///
/// Tapping navigates to detail page
class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Navigate to detail page
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => MovieDetailsPage(movieId: movie.id),
          ),
        );
      },
      child: SizedBox(
        width: 140,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster image
            Expanded(child: _buildPoster(context)),

            const SizedBox(height: 8),

            // Title
            _buildTitle(context),

            const SizedBox(height: 4),

            // Rating and year
            _buildMetadata(context),
          ],
        ),
      ),
    );
  }

  /// Build poster image with loading and error states
  Widget _buildPoster(BuildContext context) {
    final posterUrl = ImageUrlBuilder.poster(movie.posterPath);

    return AspectRatio(
      aspectRatio: 2 / 3, // Movie poster ratio
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: posterUrl != null
            ? CachedNetworkImage(
          imageUrl: posterUrl,
          fit: BoxFit.cover,

          /// Loading placeholder
          placeholder: (context, url) => Container(
            color: Colors.grey[800],
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),

          /// Error placeholder
          errorWidget: (context, url, error) => Container(
            color: Colors.grey[800],
            child: const Icon(
              Icons.movie_outlined,
              size: 48,
              color: Colors.grey,
            ),
          ),
        )
            : Container(
          color: Colors.grey[800],
          child: const Icon(
            Icons.movie_outlined,
            size: 48,
            color: Colors.grey,
          ),
        ),
      ),
    );
  }

  /// Build movie title
  Widget _buildTitle(BuildContext context) {
    return Text(
      movie.title,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        fontWeight: FontWeight.w600,
      ),
    );
  }

  /// Build rating and release year
  Widget _buildMetadata(BuildContext context) {
    return Row(
      children: [
        // Rating
        const Icon(
          Icons.star_rounded,
          size: 16,
          color: Colors.amber,
        ),
        const SizedBox(width: 4),
        Text(
          movie.formattedRating,
          style: Theme.of(context).textTheme.bodySmall,
        ),

        const SizedBox(width: 8),

        // Year
        if (movie.releaseYear != null) ...[
          const Text('•', style: TextStyle(fontSize: 12)),
          const SizedBox(width: 8),
          Text(
            movie.releaseYear!,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ],
    );
  }
}
