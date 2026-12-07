import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';

class VisitRatingBar extends StatefulWidget {
  const VisitRatingBar({
    super.key,
    this.initialRating = 0,
    this.title,
    this.onRated,
  });

  final int initialRating;
  final String? title;
  final ValueChanged<int>? onRated;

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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.itemsBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              widget.title ?? t.tapToRateYourVisit,
              style: context.regular11Secondary,
            ),
          ),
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
        ],
      ),
    );
  }
}
