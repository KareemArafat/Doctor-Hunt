import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/app/core/widgets/custom_text_field.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ChangeStatusField extends StatefulWidget {
  const ChangeStatusField({super.key, required this.statusNotifier});
  final ValueNotifier<bool> statusNotifier;

  @override
  State<ChangeStatusField> createState() => _ChangeStatusFieldState();
}

class _ChangeStatusFieldState extends State<ChangeStatusField> {
  late final TextEditingController _statusController;

  String _label(bool isActive) => isActive ? t.active : t.inactive;

  @override
  void initState() {
    super.initState();
    _statusController = TextEditingController(
      text: _label(widget.statusNotifier.value),
    );
    widget.statusNotifier.addListener(_syncLabel);
  }

  void _syncLabel() {
    _statusController.text = _label(widget.statusNotifier.value);
    setState(() {});
  }

  @override
  void dispose() {
    widget.statusNotifier.removeListener(_syncLabel);
    _statusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      isReadOnly: true,
      controller: _statusController,
      prefixIcon: Icon(
        FontAwesomeIcons.toggleOff.data,
        color: AppColors.primary,
        size: 20,
      ),
      suffixIcon: CupertinoSwitch(
        value: widget.statusNotifier.value,
        onChanged: (bool value) => widget.statusNotifier.value = value,
        activeTrackColor: AppColors.primary,
        inactiveThumbColor: AppColors.secondary,
        inactiveTrackColor: AppColors.disableItemsBackground,
      ),
    );
  }
}
