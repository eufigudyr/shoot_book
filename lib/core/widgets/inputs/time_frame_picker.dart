
import 'package:flutter/material.dart';
import '../../theme/colors.dart';

class TimeFramePicker extends StatefulWidget {
  final String initialValue;
  final ValueChanged<String> onChanged;

  const TimeFramePicker({
    super.key,
    this.initialValue = '',
    required this.onChanged,
  });

  @override
  State<TimeFramePicker> createState() => _TimeFramePickerState();
}

class _TimeFramePickerState extends State<TimeFramePicker> {
  late TimeOfDay _startTime;
  late TimeOfDay _endTime;

  @override
  void initState() {
    super.initState();

    _startTime = const TimeOfDay(hour: 10, minute: 0);
    _endTime = const TimeOfDay(hour: 14, minute: 0);

    _parseInitialValue(widget.initialValue);
  }

  void _parseInitialValue(String value) {
    final regex = RegExp(
      r'(\d{1,2}):(\d{2})\s*(AM|PM)?',
      caseSensitive: false,
    );

    final matches = regex.allMatches(value).toList();

    if (matches.isEmpty) return;

    TimeOfDay? parseMatch(RegExpMatch match) {
      int hour = int.parse(match.group(1)!);
      final minute = int.parse(match.group(2)!);
      final period = match.group(3)?.toUpperCase();

      if (minute > 59) return null;

      if (period != null) {
        if (hour < 1 || hour > 12) return null;

        if (period == 'PM' && hour != 12) {
          hour += 12;
        } else if (period == 'AM' && hour == 12) {
          hour = 0;
        }
      } else if (hour > 23) {
        return null;
      }

      return TimeOfDay(hour: hour, minute: minute);
    }

    final start = parseMatch(matches[0]);

    if (start != null) {
      _startTime = start;
    }

    if (matches.length > 1) {
      final end = parseMatch(matches[1]);

      if (end != null) {
        _endTime = end;
      }
    }
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';

    return '${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  String get _timeFrame {
    return '${_formatTime(_startTime)} - ${_formatTime(_endTime)}';
  }

  Future<TimeOfDay?> _showPicker(TimeOfDay initialTime) async {
    return showTimePicker(
      context: context,
      initialTime: initialTime,
      builder: (context, child) {
        final mediaQuery = MediaQuery.of(context);

        return MediaQuery(
          data: mediaQuery.copyWith(
            textScaler: const TextScaler.linear(1.0),
          ),
          child: Theme(
            data: Theme.of(context).copyWith(
              timePickerTheme: const TimePickerThemeData(
                dialTextStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            child: child!,
          ),
        );
      },
    );
  }

  Future<void> _pickStartTime() async {
    final picked = await _showPicker(_startTime);

    if (picked != null && mounted) {
      setState(() {
        _startTime = picked;
      });

      widget.onChanged(_timeFrame);
    }
  }

  Future<void> _pickEndTime() async {
    final picked = await _showPicker(_endTime);

    if (picked != null && mounted) {
      setState(() {
        _endTime = picked;
      });

      widget.onChanged(_timeFrame);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Time Frame',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: AppColors.textMain,
            fontSize: 14,
          ),
        ),

        const SizedBox(height: 8),

        Row(
          children: [
            Expanded(
              child: _buildTimeButton(
                time: _formatTime(_startTime),
                onTap: _pickStartTime,
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                '-',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMain,
                ),
              ),
            ),

            Expanded(
              child: _buildTimeButton(
                time: _formatTime(_endTime),
                onTap: _pickEndTime,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimeButton({
    required String time,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 16,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: AppColors.borderUnfocused,
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.access_time,
              size: 18,
              color: AppColors.primary,
            ),

            const SizedBox(width: 8),

            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  time,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textHeading,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
