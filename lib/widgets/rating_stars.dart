import 'package:flutter/material.dart';

/// A compact star rating display with the numeric rating and review
/// count, used on product cards and the details screen.
class RatingStars extends StatelessWidget {
  final double rating;
  final int? ratingCount;
  final double size;

  const RatingStars({
    super.key,
    required this.rating,
    this.ratingCount,
    this.size = 16,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.star_rounded, size: size, color: Colors.amber[700]),
        const SizedBox(width: 2),
        Text(
          rating.toStringAsFixed(1),
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        if (ratingCount != null) ...[
          const SizedBox(width: 4),
          Text(
            '($ratingCount)',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
          ),
        ],
      ],
    );
  }
}
