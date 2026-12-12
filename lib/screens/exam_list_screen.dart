import 'package:flutter/material.dart';

import '../data/exams_data.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../widgets/exam_count_badge.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  final String index;

  const ExamListScreen({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final List<Exam> sortedExams = List.of(exams);
    sortedExams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: Text('Распоред за испити - $index'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: sortedExams.length,
        itemBuilder: (context, i) {
          final exam = sortedExams[i];
          return ExamCard(
            exam: exam,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ExamDetailScreen(exam: exam),
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: ExamCountBadge(count: sortedExams.length),
    );
  }
}
