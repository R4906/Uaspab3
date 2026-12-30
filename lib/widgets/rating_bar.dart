import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

class RatingBar extends StatelessWidget {
  final int value;
  final ValueChanged<int> onChanged;

  const RatingBar({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        final star = index + 1;
        final active = star <= value;
        return GestureDetector(
          onTap: () => onChanged(star),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Icon(
              active ? Icons.star_rounded : Icons.star_outline_rounded,
              size: 32,
              color: active ? AppColors.secondary : AppColors.textMuted,
            ),
          ),
        );
      }),
    );
  }
}
