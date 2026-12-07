import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:flutter/material.dart';

/// A reusable empty state for any list or section in the app.
///
/// Pass either an [image] (asset path) or an [icon]. [dense] gives a compact
/// version for small sections such as the home page rows.
class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({
    super.key,
    required this.title,
    this.description,
    this.image,
    this.icon,
    this.dense = false,
    this.action,
  });

  final String title;
  final String? description;
  final String? image;
  final IconData? icon;
  final bool dense;
  final Widget? action;

  double get _mediaSize => dense ? 44 : 80;

  @override
  Widget build(BuildContext context) {
    final Widget media = image != null
        ? Image.asset(image!, height: _mediaSize, width: _mediaSize)
        : Container(
            height: _mediaSize,
            width: _mediaSize,
            decoration: const BoxDecoration(
              color: AppColors.itemsBackground,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon ?? Icons.inbox_outlined,
              size: _mediaSize * 0.5,
              color: AppColors.primary,
            ),
          );

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: dense ? 8 : 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            media,
            SizedBox(height: dense ? 10 : 20),
            Text(
              title,
              style: dense ? context.bold14 : context.bold16,
              textAlign: TextAlign.center,
            ),
            if (description != null && !dense) ...[
              const SizedBox(height: 8),
              Text(
                description!,
                style: context.regular12Secondary,
                textAlign: TextAlign.center,
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: 20),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}
