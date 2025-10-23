import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DateTimeFormatter {
  /// Date picker.
  static Future<DateTime?> datePicker(
    BuildContext ctx, {
    required DateTime initDate,
    required String errorFormatText,
  }) async {
    return await showDatePicker(
      locale: ctx.locale,
      context: ctx,
      initialDate: initDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365 * 10)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 10)),
      errorFormatText: errorFormatText,
    );
  }

  static Future<DateTime?> dateNowPicker(
    BuildContext ctx, {
    required DateTime initDate,
    required String errorInvalidText,
  }) async {
    return await showDatePicker(
      locale: ctx.locale,
      context: ctx,
      initialDate: initDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 10)),
      errorInvalidText: errorInvalidText,
      fieldHintText: 'dd/mm/yyyy',
    );
  }

  /// Time picker.
  static Future<TimeOfDay?> timeNowPicker(BuildContext ctx) async {
    return await showTimePicker(
      initialTime: TimeOfDay.now(),
      context: ctx,
      builder: (context, child) {
        if (MediaQuery.of(context).alwaysUse24HourFormat) {
          return child!;
        } else {
          return Localizations.override(
            context: context,
            locale: ctx.locale,
            child: child,
          );
        }
      },
    );
  }

  static Future<TimeOfDay?> timePicker(BuildContext ctx, TimeOfDay time) async {
    return await showTimePicker(
      initialTime: time,
      context: ctx,
      builder: (context, child) {
        if (MediaQuery.of(context).alwaysUse24HourFormat) {
          return child!;
        } else {
          return Localizations.override(
            context: context,
            locale: ctx.locale,
            child: child,
          );
        }
      },
    );
  }

  /// DateTime => String.
  static String dateToStr1(DateTime date) {
    return DateFormat("dd/MM/yyyy").format(date);
  }

  static String dateToStr2(DateTime date) {
    return DateFormat("HH:mm dd/MM/yyyy").format(date);
  }

  /// String => DateTime.
  static DateTime strToDate1(String date) {
    return DateFormat("dd/MM/yyyy").parse(date);
  }

  /// Utc => Local.
  static DateTime utcToLocal1(String dateUtc) {
    DateTime date = DateFormat("yyyy-MM-ddTHH:mm:sssZ").parse(dateUtc, true);
    return date.toLocal();
  }

  static String utcToLocal2(String dateUtc) {
    if (dateUtc.isEmpty) return '';
    final date = DateFormat("yyyy-MM-ddTHH:mm:ssZ").parse(dateUtc, true);
    return DateFormat("dd/MM/yyyy").format(date.toLocal());
  }

  /// Local => Utc.
  static String localToUtc1(DateTime date) {
    return DateFormat("yyyy-MM-ddTHH:mm:sssZ").format(date);
  }

  /// Format time.
  static String formatTime1(DateTime date) {
    return DateFormat("HH:mm").format(date);
  }
}
