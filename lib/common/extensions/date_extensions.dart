import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  String toAlertDate() {
    return DateFormat('MMM d, yyyy HH:mm:ss', 'en_US').format(this);
  }
}
