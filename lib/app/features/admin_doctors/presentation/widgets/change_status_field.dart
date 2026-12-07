import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_text_field.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/cupertino.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ChangeStatusField extends StatefulWidget {
  const ChangeStatusField({super.key, required this.statusController});
  final TextEditingController statusController;

  @override
  State<ChangeStatusField> createState() => _ChangeStatusFieldState();
}

class _ChangeStatusFieldState extends State<ChangeStatusField> {
  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      isReadOnly: true,
      controller: widget.statusController,
      prefixIcon: Icon(
        FontAwesomeIcons.toggleOff.data,
        color: AppColors.primary,
        size: 20,
      ),
      suffixIcon: CupertinoSwitch(
        value: widget.statusController.text == t.active,
        onChanged: (bool value) => setState(
          () => widget.statusController.text = value ? t.active : t.inactive,
        ),
        activeTrackColor: AppColors.primary,
        inactiveThumbColor: AppColors.secondary,
        inactiveTrackColor: AppColors.disableItemsBackground,
      ),
    );
  }
}
