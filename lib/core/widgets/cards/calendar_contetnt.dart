import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/shoot_model.dart';
import '../../providers/shoot_provider.dart';
import '../../theme/colors.dart';

import 'month_calendar_grid.dart';
import 'day_calendar_grid.dart';
import 'year_calendar_grid.dart';

enum CalendarView {
  month,
  day,
  year,
}

class CalendarContent extends StatefulWidget {
  const CalendarContent({super.key});

  @override
  State<CalendarContent> createState() =>
      _CalendarContentState();
}

class _CalendarContentState extends State<CalendarContent> {
  DateTime _selectedDate = DateTime.now();

  CalendarView _currentView = CalendarView.month;

  void _selectDay(DateTime date) {
    setState(() {
      _selectedDate = date;
      _currentView = CalendarView.day;
    });
  }

  void _selectMonth(DateTime date) {
    setState(() {
      _selectedDate = date;
      _currentView = CalendarView.month;
    });
  }

  void _showShootDetails(ShootModel shoot) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.surface,
          title: Text(shoot.title),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Type: ${shoot.type}'),
                const SizedBox(height: 8),

                Text(
                  'Date: ${shoot.date.day}.'
                  '${shoot.date.month}.'
                  '${shoot.date.year}',
                ),

                const SizedBox(height: 8),
                Text('Time: ${shoot.timeFrame}'),

                const SizedBox(height: 12),
                Text('Notes: ${shoot.notes}'),

                if (shoot.locations.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Text(
                    'Locations',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  ...shoot.locations.map(
                    (e) => Text('• $e'),
                  ),
                ],

                if (shoot.participants.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Text(
                    'Participants',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  ...shoot.participants.map(
                    (e) => Text('• $e'),
                  ),
                ],

                if (shoot.props.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  const Text(
                    'Props',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  ...shoot.props.map(
                    (e) => Text('• $e'),
                  ),
                ],
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ShootProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final List<ShootModel> shoots = provider.shoots;

        return Column(
          children: [
            // Перемикання режимів
            _buildViewSelector(),

            const SizedBox(height: 16),

            // Календар
            Expanded(
              child: _buildCalendar(shoots),
            ),
          ],
        );
      },
    );
  }

  Widget _buildViewSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        _viewButton('Month', CalendarView.month),
        const SizedBox(width: 8),
        _viewButton('Day', CalendarView.day),
        const SizedBox(width: 8),
        _viewButton('Year', CalendarView.year),
      ],
    );
  }

  Widget _viewButton(String title, CalendarView view) {
    final isSelected = _currentView == view;

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentView = view;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : AppColors.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: AppColors.borderUnfocused,
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: isSelected
                ? Colors.white
                : AppColors.textMain,
          ),
        ),
      ),
    );
  }

  Widget _buildCalendar(List<ShootModel> shoots) {
    switch (_currentView) {
      case CalendarView.month:
        return MonthCalendarGrid(
          selectedDate: _selectedDate,
          shoots: shoots,
          onDaySelected: _selectDay,
          onShootTap: _showShootDetails,
        );

      case CalendarView.day:
        return DayCalendarGrid(
          selectedDate: _selectedDate,
          shoots: shoots,
          onShootTap: _showShootDetails,
        );

      case CalendarView.year:
        return YearCalendarGrid(
          selectedDate: _selectedDate,
          shoots: shoots,
          onMonthSelected: _selectMonth,
        );
    }
  }
}