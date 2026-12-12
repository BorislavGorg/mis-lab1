import 'package:flutter_test/flutter_test.dart';

import 'package:lab1/main.dart';

void main() {
  testWidgets('Почетниот екран го прикажува насловот и беџот',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ExamScheduleApp());

    expect(find.textContaining('Распоред за испити'), findsOneWidget);
    expect(find.textContaining('Вкупно испити'), findsOneWidget);
  });
}
