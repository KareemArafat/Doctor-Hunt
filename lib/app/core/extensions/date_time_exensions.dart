import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

extension TimeOfDayFormatting on TimeOfDay {
  String to24HourString() {
    return '${hour.toString().padLeft(2, '0')}:'
        '${minute.toString().padLeft(2, '0')}';
  }
}

extension StringTimeParsing on String {
  TimeOfDay toTimeOfDay() {
    final parts = split(':');
    return TimeOfDay(
      hour: int.tryParse(parts[0]) ?? 9,
      minute: int.tryParse(parts.length > 1 ? parts[1] : '0') ?? 0,
    );
  }
}

extension StringDateTimeExtensions on String {
  String toDisplayDate({String? locale}) {
    final parsed = DateTime.tryParse(this);
    if (parsed == null) return this;
    return DateFormat('dd MMM yyyy', locale).format(parsed);
  }
}

// import 'package:hrzz/generated/translations.g.dart';
// import 'package:intl/intl.dart' show DateFormat;

// extension DateTimeFormat on DateTime {
//   DateTime adjustForCountryTimeZone(DateTime dateTime) {
//     // Get the time zone offset for the specified country
//     final Duration timeZoneOffset = DateTime.now().timeZoneOffset;

//     // Adjust the date time by the time zone offset
//     return dateTime.add(timeZoneOffset);
//   }

//   String get formattedDate =>
//       DateFormat('dd / MM / yyyy', LocaleSettings.currentLocale.name)
//           .format(adjustForCountryTimeZone(this));

//   String get formattedTime =>
//       DateFormat('hh : mm a', LocaleSettings.currentLocale.name)
//           .format(adjustForCountryTimeZone(this));

//   bool get isToday {
//     final now = DateTime.now();
//     return isAtSameMomentAs(now);
//   }

//   bool get isYesterday {
//     final yesterday = DateTime.now().subtract(const Duration(days: 1));
//     return isAtSameMomentAs(yesterday);
//   }

//   bool get isOlder {
//     return !isToday && !isYesterday;
//   }

//   String get groupingLabel {
//     if (isToday) {
//       return tr.today;
//     } else if (isYesterday) {
//       return tr.yesterday;
//     } else {
//       return formattedDate;
//     }
//   }
// }
