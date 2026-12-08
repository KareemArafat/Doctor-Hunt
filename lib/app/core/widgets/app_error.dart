import 'package:doctor_hunt/app/core/widgets/custom_error_widget.dart';
import 'package:flutter/material.dart';

class AppError extends StatelessWidget {
  const AppError({super.key, required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(child: CustomErrorWidget(message: message));
  }
}
