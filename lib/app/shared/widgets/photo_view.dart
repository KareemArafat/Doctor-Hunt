import 'dart:convert';
import 'dart:io';

import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:flutter/material.dart';

class PhotoView extends StatelessWidget {
  const PhotoView({
    super.key,
    required this.name,
    required this.radius,
    this.photo,
    this.icon,
    this.onTap,
    this.textStyle,
    this.isAvatar = true,
    this.backGroundColor = AppColors.primary,
  });
  final String name;
  final String? photo;
  final String? icon;
  final Function()? onTap;
  final double radius;
  final TextStyle? textStyle;
  final bool isAvatar;
  final Color backGroundColor;

  Widget _buildPhoto(Widget initials) {
    final path = photo!;

    Widget onError(BuildContext context, Object error, StackTrace? stack) {
      return initials;
    }

    if (path.startsWith('data:')) {
      try {
        return Image.memory(
          base64Decode(path.split(',').last),
          fit: BoxFit.cover,
          errorBuilder: onError,
        );
      } catch (_) {
        return initials;
      }
    }
    if (path.startsWith('http')) {
      return Image.network(path, fit: BoxFit.cover, errorBuilder: onError);
    }
    if (path.startsWith('assets/')) {
      return Image.asset(path, fit: BoxFit.cover, errorBuilder: onError);
    }
    return Image.file(File(path), fit: BoxFit.cover, errorBuilder: onError);
  }

  Widget _clipPhoto(Widget child) {
    final sized = SizedBox.expand(child: child);
    if (!isAvatar) return sized;
    return ClipOval(child: sized);
  }

  @override
  Widget build(BuildContext context) {
    String getFirstLitter() {
      if (name.trim().isEmpty) return '';
      final words = name.toUpperCase().trim().split(RegExp(r'\s+'));
      return words.length >= 2 ? '${words[0][0]}${words[1][0]}' : words[0][0];
    }

    return Center(
      child: GestureDetector(
        onTap: onTap,
        child: Stack(
          children: [
            Container(
              height: radius,
              width: radius,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: backGroundColor,
                border: icon != null
                    ? Border.all(color: AppColors.white, width: 3)
                    : null,
                shape: isAvatar ? BoxShape.circle : BoxShape.rectangle,
              ),
              child: photo != null && photo!.isNotEmpty
                  ? _clipPhoto(
                      _buildPhoto(
                        Center(
                          child: Text(
                            getFirstLitter(),
                            style: textStyle ?? context.bold20White,
                          ),
                        ),
                      ),
                    )
                  : Center(
                      child: Text(
                        getFirstLitter(),
                        style: textStyle ?? context.bold20White,
                      ),
                    ),
            ),
            if (icon != null)
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  height: 32,
                  width: 32,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    border: Border.all(color: AppColors.white, width: 2),
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(icon!, height: 16, width: 16),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
