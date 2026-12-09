import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_text_button.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';

class DeleteDoctorConfirm extends StatelessWidget {
  const DeleteDoctorConfirm({super.key});

  @override
  Widget build(BuildContext context) {
    final signoutMessageWidth = (TextPainter(
      text: TextSpan(
        text: t.logoutConfirmationMessage,
        style: context.regular16Secondary,
      ),
      textDirection: Directionality.of(context),
    )..layout()).width;
    return AlertDialog(
      backgroundColor: AppColors.white,
      insetPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Text(t.deleteDoctor, style: context.bold20),
      content: SizedBox(
        width: signoutMessageWidth,
        child: Text(
          t.deleteDoctorConfirmationMessage,
          style: context.regular16Secondary,
        ),
      ),
      actions: [
        CustomTextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(t.cancel, style: context.medium16Primary),
        ),
        CustomTextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(t.yes, style: context.medium16Primary),
        ),
      ],
    );
  }
}
