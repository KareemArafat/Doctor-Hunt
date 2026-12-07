import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class WorkingDaysToggle extends StatelessWidget {
  const WorkingDaysToggle({
    super.key,
    required this.day,
    required this.enabled,
    required this.onChanged,
  });
  final String day;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              color: enabled
                  ? AppColors.itemsBackground
                  : AppColors.disableItemsBackground,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              FontAwesomeIcons.calendarDay.data,
              size: 15,
              color: enabled ? AppColors.primary : AppColors.secondary,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              day,
              style: enabled ? context.medium14 : context.medium14Secondary,
            ),
          ),
          CupertinoSwitch(
            value: enabled,
            onChanged: onChanged,
            activeTrackColor: AppColors.primary,
            inactiveTrackColor: AppColors.disableItemsBackground,
          ),
        ],
      ),
    );
  }
}
