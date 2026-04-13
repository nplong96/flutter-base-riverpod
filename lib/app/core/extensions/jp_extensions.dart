import 'package:intl/intl.dart';

extension JPDateTimeExt on DateTime {
  String get jpDate => DateFormat('yyyy/MM/dd', 'ja_JP').format(this);
  String get jpTime => DateFormat('HH:mm', 'ja_JP').format(this);
  String get jpDateTime => DateFormat('yyyy/MM/dd HH:mm', 'ja_JP').format(this);
}

extension JPCurrencyExt on num {
  String get jpy {
    final formatter = NumberFormat.currency(
      locale: 'ja_JP',
      symbol: '¥',
      decimalDigits: 0,
    );
    return formatter.format(this);
  }
}
