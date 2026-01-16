import 'package:flutter/material.dart';

/// Reusable error view widget
///
/// Shows:
/// - Error icon
/// - Error message
/// - Retry button
///
/// Usage:
/// ```dart
/// ErrorView(
///   message: 'Failed to load movies',
///   onRetry: () => ref.read(provider.notifier).refresh(),
/// )
/// ```
class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ErrorView({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Error icon
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red[300],
            ),

            const SizedBox(height: 16),

            // Error message
            Text(
              'Oops! Something went wrong',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 8),

            Text(
              _extractErrorMessage(message),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[400],
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),

            // Retry button
            if (onRetry != null)
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
              ),
          ],
        ),
      ),
    );
  }

  /// Extract user-friendly message from error
  String _extractErrorMessage(String error) {
    // Remove "Exception: " prefix if present
    if (error.startsWith('Exception: ')) {
      return error.substring(11);
    }

    // Handle common error patterns
    if (error.contains('SocketException') || error.contains('network')) {
      return 'No internet connection. Please check your network.';
    }

    if (error.contains('timeout')) {
      return 'Request timeout. Please try again.';
    }

    return error;
  }
}
