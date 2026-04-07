import 'package:flutter/material.dart';

/// Widget que muestra un rating con estrellas visuales.
class StarRating extends StatelessWidget {
  final double rating;
  final int count;
  final double starSize;

  const StarRating({
    super.key,
    required this.rating,
    required this.count,
    this.starSize = 20,
  });

  @override
  Widget build(BuildContext context) {
    if (count == 0) {
      return Text('Sin calificaciones',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: Colors.grey));
    }

    return Row(
      children: [
        ...List.generate(5, (i) {
          if (i < rating.floor()) {
            return Icon(Icons.star_rounded,
                size: starSize, color: Colors.amber.shade700);
          } else if (i < rating) {
            return Icon(Icons.star_half_rounded,
                size: starSize, color: Colors.amber.shade700);
          }
          return Icon(Icons.star_outline_rounded,
              size: starSize, color: Colors.grey.shade400);
        }),
        const SizedBox(width: 6),
        Text(
          '$rating  ($count reseñas)',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: Colors.grey.shade600),
        ),
      ],
    );
  }
}
