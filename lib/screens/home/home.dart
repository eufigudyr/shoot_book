import 'package:flutter/material.dart';
import '../../core/enums/calendar_view_mode.dart';
import '../../core/theme/colors.dart';
import '../../core/widgets/cards/sidebar.dart';
import '../../core/widgets/headers/calendar_header.dart';
import '../../core/widgets/cards/day_calendar_grid.dart';
import '../../core/widgets/cards/month_calendar_grid.dart';
import '../../core/widgets/cards/year_calendar_grid.dart';
import '../../core/widgets/buttons/add_shoot_button.dart';
import 'add_shoot_screen.dart';
import 'edit_shoot_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  CalendarViewMode _viewMode = CalendarViewMode.month;
  DateTime _selectedDate = DateTime.now();

  // Навігація стрілками
  void _onPrevious() {
    setState(() {
      switch (_viewMode) {
        case CalendarViewMode.day:
          _selectedDate = _selectedDate.subtract(const Duration(days: 1));
          break;
        case CalendarViewMode.month:
          _selectedDate = DateTime(_selectedDate.year, _selectedDate.month - 1, 1);
          break;
        case CalendarViewMode.year:
          _selectedDate = DateTime(_selectedDate.year - 1, 1, 1);
          break;
      }
    });
  }

  void _onNext() {
    setState(() {
      switch (_viewMode) {
        case CalendarViewMode.day:
          _selectedDate = _selectedDate.add(const Duration(days: 1));
          break;
        case CalendarViewMode.month:
          _selectedDate = DateTime(_selectedDate.year, _selectedDate.month + 1, 1);
          break;
        case CalendarViewMode.year:
          _selectedDate = DateTime(_selectedDate.year + 1, 1, 1);
          break;
      }
    });
  }

  // Перемикання режиму
  void _onModeChanged(CalendarViewMode mode) {
    setState(() => _viewMode = mode);
  }

  // Вибір дня в місячному вигляді
  void _onDaySelected(DateTime date) {
    setState(() {
      _selectedDate = date;
      _viewMode = CalendarViewMode.day;
    });
  }

  // Вибір місяця в річному вигляді
  void _onMonthSelected(DateTime date) {
    setState(() {
      _selectedDate = date;
      _viewMode = CalendarViewMode.month;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: AddShootButton(onPressed: () {
        Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AddShootScreen()),
      );
      }),
      body: Row(
        children: [
          const AppSidebar(currentIndex: 0),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CalendarHeader(
                    viewMode: _viewMode,
                    selectedDate: _selectedDate,
                    onModeChanged: _onModeChanged,
                    onPrevious: _onPrevious,
                    onNext: _onNext,
                  ),
                  const SizedBox(height: 32),
                  Expanded(child: _buildCalendarBody()),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarBody() {
    switch (_viewMode) {
      case CalendarViewMode.day:
        return const DayCalendarGrid();
      case CalendarViewMode.month:
        return MonthCalendarGrid(
          selectedDate: _selectedDate,
          onDaySelected: _onDaySelected,
        );
      case CalendarViewMode.year:
        return YearCalendarGrid(
          selectedDate: _selectedDate,
          onMonthSelected: _onMonthSelected,
        );
    }
  }
}