import 'package:doctor_hunt/app/core/themes/app_colors.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SlotDurationField extends StatefulWidget {
  const SlotDurationField({
    super.key,
    this.initialDuration,
    required this.onDurationChanged,
  });

  final int? initialDuration;
  final ValueChanged<int> onDurationChanged;

  @override
  State<SlotDurationField> createState() => _SlotDurationFieldState();
}

class _SlotDurationFieldState extends State<SlotDurationField> {
  static const _slotOptions = [15, 20, 30, 45, 60];
  late int _selectedDuration;

  @override
  void initState() {
    super.initState();
    _selectedDuration = widget.initialDuration ?? 30;
  }

  void _showSlotPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 16),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.disableItemsBackground,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Text(t.slotDuration, style: context.bold16),
              const SizedBox(height: 8),
              ..._slotOptions.map(
                (minutes) => ListTile(
                  title: Text('$minutes ${t.minutes}', style: context.medium14),
                  trailing: _selectedDuration == minutes
                      ? const Icon(Icons.check_circle, color: AppColors.primary)
                      : null,
                  onTap: () {
                    setState(() => _selectedDuration = minutes);
                    widget.onDurationChanged(minutes);
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _showSlotPicker,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.cardBorder),
        ),
        child: Row(
          children: [
            Icon(
              FontAwesomeIcons.clockRotateLeft.data,
              size: 16,
              color: AppColors.primary,
            ),
            const SizedBox(width: 10),
            Text('$_selectedDuration ${t.minutes}', style: context.medium14),
            const Spacer(),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: AppColors.secondary,
            ),
          ],
        ),
      ),
    );
  }
}
