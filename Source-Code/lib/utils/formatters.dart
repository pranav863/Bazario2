import 'package:intl/intl.dart';

abstract final class Formatters {
  static final NumberFormat _currency = NumberFormat.currency(symbol: r'$');

  static String currency(double amount) => _currency.format(amount);
}
