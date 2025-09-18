import 'package:intl/intl.dart';

extension DateTimeValidatorExt on DateTime? {
  String? validateDate() {
    if (this == null) {
      return "Please select a date";
    }
    return DateFormat("d MMMM").format(this!); // e.g. "18 September"
  }

  String? validateTime() {
    if (this == null) {
      return "Please select a time";
    }
    return DateFormat("HH:mm").format(this!); // e.g. "21:30"
  }
}