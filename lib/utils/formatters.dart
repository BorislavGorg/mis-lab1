String _two(int n) => n.toString().padLeft(2, '0');

/// 20.01.2027
String formatDate(DateTime d) => '${_two(d.day)}.${_two(d.month)}.${d.year}';

/// 09:00
String formatTime(DateTime d) => '${_two(d.hour)}:${_two(d.minute)}';

const List<String> _weekdays = [
  'Понеделник',
  'Вторник',
  'Среда',
  'Четврток',
  'Петок',
  'Сабота',
  'Недела',
];

/// Понеделник
String formatWeekday(DateTime d) => _weekdays[d.weekday - 1];

/// "X дена, Y часа"
String formatTimeLeft(Duration duration) {
  final days = duration.inDays;
  final hours = duration.inHours % 24;
  return '$days дена, $hours часа';
}
