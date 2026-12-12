import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../utils/formatters.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.isPast;

    // Идни испити: бела картичка; поминати: сива картичка.
    final Color cardColor = isPast ? Colors.grey.shade300 : Colors.white;
    final Color textColor = isPast ? Colors.grey.shade600 : Colors.black87;
    final Color iconColor = isPast ? Colors.grey.shade600 : Colors.teal;

    return Card(
      color: cardColor,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subjectName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: iconColor),
                  const SizedBox(width: 4),
                  Text(formatDate(exam.dateTime),
                      style: TextStyle(color: textColor)),
                  const SizedBox(width: 16),
                  Icon(Icons.access_time, size: 16, color: iconColor),
                  const SizedBox(width: 4),
                  Text(formatTime(exam.dateTime),
                      style: TextStyle(color: textColor)),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.room, size: 16, color: iconColor),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(exam.rooms.join(', '),
                        style: TextStyle(color: textColor)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
