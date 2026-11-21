
import '../../models/shoot_model.dart';

class ShootCalendarHelpers {

  // Перевірка, чи належить фотосесія до конкретного дня
  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year &&
        a.month == b.month &&
        a.day == b.day;
  }

  // Отримати всі фотосесії конкретного дня
  static List<ShootModel> getShootsForDay(
    List<ShootModel> shoots,
    DateTime date,
  ) {
    final result = shoots.where(
      (shoot) => isSameDay(shoot.date, date),
    ).toList();

    result.sort((a, b) {
      return parseStartTime(a.timeFrame)
          .compareTo(parseStartTime(b.timeFrame));
    });

    return result;
  }

  // Перетворення часу в кількість хвилин від початку доби
  static int _parseTime(String value) {
    final time = value.trim().toUpperCase();

    final match = RegExp(
      r'^(\d{1,2}):(\d{2})\s*(AM|PM)?$',
    ).firstMatch(time);

    if (match == null) return 0;

    int hour = int.parse(match.group(1)!);
    final minute = int.parse(match.group(2)!);
    final period = match.group(3);

    if (period == 'PM' && hour != 12) {
      hour += 12;
    } else if (period == 'AM' && hour == 12) {
      hour = 0;
    }

    return hour * 60 + minute;
  }

  // Час початку
  static int parseStartTime(String timeFrame) {
    final parts = timeFrame.split(RegExp(r'\s*-\s*'));

    if (parts.isEmpty) return 0;

    return _parseTime(parts.first);
  }

  // Час завершення
  static int parseEndTime(String timeFrame) {
    final parts = timeFrame.split(RegExp(r'\s*-\s*'));

    if (parts.length < 2) {
      return parseStartTime(timeFrame) + 60;
    }

    int end = _parseTime(parts[1]);
    final start = parseStartTime(timeFrame);

    // Якщо фотосесія завершується після опівночі
    if (end <= start) {
      end += 24 * 60;
    }

    return end;
  }

  // Перевірка на сьогоднішню дату
  static bool isToday(DateTime date) {
    return isSameDay(date, DateTime.now());
  }

  // Назва місяця
  static String getMonthName(int month) {
    const months = [
      'January', 'February', 'March',
      'April', 'May', 'June',
      'July', 'August', 'September',
      'October', 'November', 'December',
    ];

    return months[month - 1];
  }

  // Форматування дати
  static String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.'
        '${date.month.toString().padLeft(2, '0')}.'
        '${date.year}';
  }
}