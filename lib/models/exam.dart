class Exam {
  final String subjectName;
  final DateTime dateTime;
  final List<String> rooms;

  const Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });

  /// Испитот е поминат ако неговиот термин е пред моменталното време.
  bool get isPast => dateTime.isBefore(DateTime.now());

  /// Преостанато време до испитот (негативно ако е поминат).
  Duration get timeLeft => dateTime.difference(DateTime.now());
}
