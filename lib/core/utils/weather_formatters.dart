import 'time_utils.dart';

String formatTemp(double c) => '${c.round()}°';

String formatHour(String apiTime) {
  final h = parseApiTime(apiTime).hour;
  final h12 = h % 12 == 0 ? 12 : h % 12;
  return '$h12 ${h < 12 ? 'AM' : 'PM'}';
}

String formatWeekday(String apiDate, {bool isToday = false}) {
  if (isToday) return 'Today';
  const names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  return names[parseApiTime(apiDate).weekday - 1];
}

String formatDateTimeLabel(String apiTime) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  final dt = parseApiTime(apiTime);
  return '${formatWeekday(apiTime)}, ${dt.day} ${months[dt.month - 1]}';
}