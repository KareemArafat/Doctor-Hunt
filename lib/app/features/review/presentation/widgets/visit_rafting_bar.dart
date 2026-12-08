import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_button.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';

class VisitRatingBar extends StatefulWidget {
  const VisitRatingBar({
    super.key,
    this.initialRating = 0,
    this.title,
    this.onRated,
    this.onSubmit,
  });

  final int initialRating;
  final String? title;

  final ValueChanged<int>? onRated;
  final ValueChanged<int>? onSubmit;

  @override
  State<VisitRatingBar> createState() => _VisitRatingBarState();
}

class _VisitRatingBarState extends State<VisitRatingBar> {
  late int _rating;

  @override
  void initState() {
    super.initState();
    _rating = widget.initialRating;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(5, (index) {
            final starIndex = index + 1;
            final isFilled = starIndex <= _rating;
            return GestureDetector(
              onTap: () {
                setState(() => _rating = starIndex);
                widget.onRated?.call(starIndex);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Icon(
                  isFilled ? Icons.star_rounded : Icons.star_border_rounded,
                  size: 20,
                  color: AppColors.rateStar,
                ),
              ),
            );
          }),
        ),
        if (widget.onSubmit != null) ...[
          const SizedBox(width: 6),
          CustomButton(
            size: Size(60, 40),
            onPressed: _rating == 0 ? null : () => widget.onSubmit!(_rating),
            backgroundColor: _rating == 0
                ? AppColors.disableItemsBackground
                : AppColors.primary,
            child: Text(t.rate, style: context.semiBold12White),
          ),
        ],
      ],
    );
  }
}
