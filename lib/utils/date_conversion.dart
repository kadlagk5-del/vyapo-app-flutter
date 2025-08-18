import 'package:intl/intl.dart';

import 'logger_service.dart';

class DateTimeConversion {
  DateTimeConversion._internal();

  static final DateTimeConversion _instance = DateTimeConversion._internal();

  factory DateTimeConversion() {
    return _instance;
  }

  /// Format 08:00 AM
static String parseShiftTime(dynamic timestamp) {
  try {
    int timeInMillis = (timestamp is int) 
        ? timestamp 
        : int.parse(timestamp.toString());
    
    return DateFormat('hh:mm a').format(
        DateTime.fromMillisecondsSinceEpoch(timeInMillis));
  } catch (e) {
    LoggerService.log("Error parsing time: $e");
    return "Invalid time";
  }
}

}
