import 'package:flutter/material.dart';
import '../../theme/colors.dart';
import '../../models/shoot_model.dart';

// Сітка календаря для перегляду дня
class DayCalendarGrid extends StatefulWidget {
  final DateTime selectedDate;
  final List<ShootModel> shoots;
  final ValueChanged<ShootModel> onShootTap;

  const DayCalendarGrid({
    super.key,
    required this.selectedDate,
    required this.shoots,
    required this.onShootTap,
  });

  @override
  State<DayCalendarGrid> createState() => _DayCalendarGridState();
}

class _DayCalendarGridState extends State<DayCalendarGrid> {
  final ScrollController _scrollController = ScrollController();

  // Висота однієї години
  static const double hourHeight = 72;

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dayShoots = widget.shoots.where((shoot) {
      return _isSameDay(shoot.date, widget.selectedDate);
    }).toList();

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderUnfocused),
      ),
      child: Scrollbar(
        controller: _scrollController,
        thumbVisibility: true,
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: SizedBox(
            height: hourHeight * 24,
            child: Stack(
              children: [
                // Лінії та позначки годин
                for (int i = 0; i < 24; i++)
                  Positioned(
                    top: i * hourHeight,
                    left: 0,
                    right: 0,
                    height: hourHeight,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 70,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 16),
                            child: Text(
                              '${i.toString().padLeft(2, '0')}:00',
                              style: const TextStyle(
                                color: AppColors.hintText,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),

                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(
                              top: 8,
                              right: 32,
                            ),
                            child: Container(
                              height: 0.5,
                              color: AppColors.borderUnfocused,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                // Картки фотосесій
                for (final shoot in dayShoots)
                  _buildShootCard(shoot),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Картка фотосесії з позицією відповідно до часу
  Widget _buildShootCard(ShootModel shoot) {
    final startMinutes = _getStartMinutes(shoot.timeFrame);
    final endMinutes = _getEndMinutes(shoot.timeFrame);

    if (startMinutes == null) {
      return const SizedBox.shrink();
    }

    final end = endMinutes ?? startMinutes + 60;

    final top = startMinutes * hourHeight / 60;
    final duration = (end - startMinutes).clamp(30, 1440);
    final height = duration * hourHeight / 60;

    return Positioned(
      top: top + 8,
      left: 70,
      right: 32,
      height: height - 8,
      child: GestureDetector(
        onTap: () => widget.onShootTap(shoot),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppColors.primary.withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                shoot.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textHeading,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                shoot.timeFrame,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),

              if (shoot.type.isNotEmpty)
                Text(
                  shoot.type,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.hintText,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // Отримання часу початку у хвилинах від початку доби
  int? _getStartMinutes(String timeFrame) {
    final times = _getTimes(timeFrame);

    if (times.isEmpty) return null;

    return times[0];
  }

  // Отримання часу завершення у хвилинах від початку доби
  int? _getEndMinutes(String timeFrame) {
    final times = _getTimes(timeFrame);

    if (times.length < 2) return null;

    int end = times[1];

    if (end <= times[0]) {
      end += 24 * 60;
    }

    return end;
  }

  // Перетворення часу з рядка у хвилини
  List<int> _getTimes(String timeFrame) {
    final regex = RegExp(
      r'(\d{1,2}):(\d{2})\s*(AM|PM)?',
      caseSensitive: false,
    );

    final matches = regex.allMatches(timeFrame);
    final result = <int>[];

    for (final match in matches) {
      int hour = int.parse(match.group(1)!);
      final minute = int.parse(match.group(2)!);
      final period = match.group(3)?.toUpperCase();

      if (minute > 59) continue;

      if (period != null) {
        if (hour < 1 || hour > 12) continue;

        if (period == 'PM' && hour != 12) {
          hour += 12;
        } else if (period == 'AM' && hour == 12) {
          hour = 0;
        }
      } else {
        if (hour > 23) continue;
      }

      result.add(hour * 60 + minute);
    }

    return result;
  }

  // Перевірка чи однакові дати
  bool _isSameDay(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }
}