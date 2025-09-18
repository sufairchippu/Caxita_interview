import 'package:intl/intl.dart';

class Validator {
  static String? dateValidator(DateTime? value) {
    if (value == null) {
      return "Please select a date";
    }
    return DateFormat("d MMMM").format(value); // e.g. "18 September"
  }

  static String? timeValidator(DateTime? value) {
    if (value == null) {
      return "Please select a time";
    }
    return DateFormat("HH:mm").format(value); // e.g. "21:30"
  }
}