# Распоред за испити – Лабораториска вежба 1

Flutter апликација за преглед на распоред на испити.

## Функционалности
- Листа од 12 испити во картички (`Card`), подредени хронолошки
- За секој испит: предмет, датум, време, простории (со икони)
- Различни бои за поминати (сиви) и претстојни (индиго) испити
- Беџ на дното со вкупниот број на испити
- Детален преглед при клик на картичка, со преостанато време во формат „X дена, Y часа“

## Структура
```
lib/
├── main.dart
├── data/exams_data.dart          # статички (hardcoded) испити
├── models/exam.dart              # класа Exam
├── screens/
│   ├── exam_list_screen.dart     # почетен екран
│   └── exam_detail_screen.dart   # детален преглед
├── utils/formatters.dart         # форматирање датум/време
└── widgets/
    ├── exam_card.dart
    ├── exam_count_badge.dart
    └── detail_row.dart
```

## Стартување
```bash
flutter pub get
flutter run
```

## Screenshots
| Листа на испити | Детален преглед |
|---|---|
| ![Листа](screenshots/list.png) | ![Детали](screenshots/details.png) |
