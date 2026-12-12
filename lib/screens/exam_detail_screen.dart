import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../utils/formatters.dart';
import '../widgets/detail_row.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final String timeLeftText = exam.isPast
        ? 'Испитот е поминат'
        : formatTimeLeft(exam.timeLeft);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    exam.subjectName,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Divider(),
                DetailRow(
                  icon: Icons.calendar_today,
                  label: 'Датум',
                  value: formatDate(exam.dateTime),
                ),
                DetailRow(
                  icon: Icons.access_time,
                  label: 'Време',
                  value: formatTime(exam.dateTime),
                ),
                DetailRow(
                  icon: Icons.room,
                  label: 'Простории',
                  value: exam.rooms.join(', '),
                ),
                DetailRow(
                  icon: Icons.timer,
                  label: 'Преостанато време',
                  value: timeLeftText,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
