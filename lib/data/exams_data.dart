import '../models/exam.dart';

/// Статички (hardcoded) податоци за испитите.
/// Намерно не се подредени – сортирањето се прави во почетниот екран.
final List<Exam> exams = [
  Exam(
    subjectName: 'Мобилни информациски системи',
    dateTime: DateTime(2027, 1, 20, 9, 0),
    rooms: ['Лаб 215', 'Лаб 200АБ'],
  ),
  Exam(
    subjectName: 'Напредно програмирање',
    dateTime: DateTime(2026, 11, 14, 10, 0),
    rooms: ['Лаб 138', 'Лаб 2'],
  ),
  Exam(
    subjectName: 'Менаџмент на информациски системи',
    dateTime: DateTime(2026, 11, 16, 12, 30),
    rooms: ['Амф. Б', 'Амф. МФ'],
  ),
  Exam(
    subjectName: 'Тестирање на софтвер',
    dateTime: DateTime(2027, 1, 22, 13, 0),
    rooms: ['Лаб 13', 'Лаб 12'],
  ),
  Exam(
    subjectName: 'Континуирана интеграција и испорака',
    dateTime: DateTime(2027, 1, 25, 8, 0),
    rooms: ['Лаб 117'],
  ),
  Exam(
    subjectName: 'Мултимедиски системи',
    dateTime: DateTime(2026, 11, 28, 11, 0),
    rooms: ['Амф. 3'],
  ),
  Exam(
    subjectName: 'Вовед во наука за податоци',
    dateTime: DateTime(2027, 1, 27, 10, 0),
    rooms: ['Лаб 215', 'Лаб 3'],
  ),
  Exam(
    subjectName: 'Интеракција човек-компјутер',
    dateTime: DateTime(2026, 12, 18, 14, 0),
    rooms: ['Амф. Б'],
  ),
  Exam(
    subjectName: 'Електронска и мобилна трговија',
    dateTime: DateTime(2027, 1, 29, 12, 0),
    rooms: ['Лаб 138', 'Лаб 117'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2026, 11, 21, 9, 30),
    rooms: ['Лаб 200АБ', 'Лаб 200В'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2027, 2, 2, 8, 30),
    rooms: ['Амф. МФ'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи и безбедност',
    dateTime: DateTime(2027, 2, 4, 11, 30),
    rooms: ['Лаб 2', 'Лаб 3', 'Лаб 12'],
  ),
];
