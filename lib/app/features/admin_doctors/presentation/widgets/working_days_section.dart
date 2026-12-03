import 'package:doctor_hunt/app/core/widgets/custom_divider.dart';
import 'package:doctor_hunt/app/features/admin_doctors/presentation/widgets/working_days_toggle.dart';
import 'package:doctor_hunt/app/shared/widgets/shadow_card.dart';
import 'package:doctor_hunt/generated/app_styles.dart';
import 'package:doctor_hunt/generated/strings.g.dart';
import 'package:flutter/material.dart';

class WorkingDaysSection extends StatefulWidget {
  const WorkingDaysSection({
    super.key,
    this.initialDays,
    required this.onChanged,
  });

  final List<String>? initialDays;
  final ValueChanged<List<String>> onChanged;

  @override
  State<WorkingDaysSection> createState() => _WorkingDaysSectionState();
}

class _WorkingDaysSectionState extends State<WorkingDaysSection> {
  late final Set<String> enabledDays;
  final days = [
    'Saturday',
    'Sunday',
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
  ];

  @override
  void initState() {
    super.initState();
    enabledDays = {...?widget.initialDays};
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(t.workingDays, style: context.bold16),
            Text(
              '${enabledDays.length} ${t.daysEnabled}',
              style: context.medium12Primary,
            ),
          ],
        ),
        const SizedBox(height: 12),
        ShadowCard(
          child: Column(
            children: [
              for (int i = 0; i < days.length; i++) ...[
                WorkingDaysToggle(
                  day: days[i],
                  enabled: enabledDays.contains(days[i]),
                  onChanged: (value) {
                    setState(
                      () => value
                          ? enabledDays.add(days[i])
                          : enabledDays.remove(days[i]),
                    );
                    widget.onChanged(days.where(enabledDays.contains).toList());
                  },
                ),
                if (i < days.length - 1) const CustomDivider(),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
