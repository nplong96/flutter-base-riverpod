import 'package:intl/intl.dart';

extension DateTimeUtcExtension on DateTime {
  /// 00:00:00 local -> UTC ISO
  String get startOfDayUtc {
    final localStart = DateTime(year, month, day);
    return localStart.toUtc().toIso8601String();
  }

  /// 23:59:59.999 local -> UTC ISO
  String get endOfDayUtc {
    final localEnd = DateTime(year, month, day, 23, 59, 59, 999);
    return localEnd.toUtc().toIso8601String();
  }
}

extension JPDateTimeExt on String {
  String get jpDate =>
      DateFormat('yyyy/MM/dd', 'ja_JP').format(DateTime.parse(this));
  String get jpTime =>
      DateFormat('HH:mm', 'ja_JP').format(DateTime.parse(this));
  String get jpDateTime =>
      DateFormat('yyyy/MM/dd HH:mm', 'ja_JP').format(DateTime.parse(this));
}
