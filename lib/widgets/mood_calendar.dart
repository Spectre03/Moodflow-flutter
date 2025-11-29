import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../models/mood_entry.dart';
import '../services/storage_service.dart';
import '../theme/app_theme.dart';

class MoodCalendar extends StatefulWidget {
  final Function(DateTime)? onDaySelected;

  const MoodCalendar({
    super.key,
    this.onDaySelected,
  });

  @override
  State<MoodCalendar> createState() => _MoodCalendarState();
}

class _MoodCalendarState extends State<MoodCalendar> {
  final StorageService _storageService = StorageService();
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  Map<DateTime, MoodEntry> _moodEntries = {};

  @override
  void initState() {
    super.initState();
    _loadMoodEntries();
  }

  Future<void> _loadMoodEntries() async {
    final entries = await _storageService.getAllMoodEntries();
    setState(() {
      _moodEntries = {
        for (var entry in entries) entry.dateOnly: entry
      };
    });
  }

  Color? _getMoodColorForDay(DateTime day) {
    final dateOnly = DateTime(day.year, day.month, day.day);
    final entry = _moodEntries[dateOnly];
    return entry != null ? Color(entry.colorValue) : null;
  }

  @override
  Widget build(BuildContext context) {
    return TableCalendar(
      firstDay: DateTime.utc(2020, 1, 1),
      lastDay: DateTime.utc(2030, 12, 31),
      focusedDay: _focusedDay,
      selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
      calendarFormat: CalendarFormat.month,
      startingDayOfWeek: StartingDayOfWeek.monday,
      
      // Styling
      calendarStyle: CalendarStyle(
        outsideDaysVisible: false,
        weekendTextStyle: TextStyle(
          color: Theme.of(context).colorScheme.primary,
        ),
        todayDecoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
          shape: BoxShape.circle,
        ),
        selectedDecoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          shape: BoxShape.circle,
        ),
        markerDecoration: const BoxDecoration(
          shape: BoxShape.circle,
        ),
      ),
      
      headerStyle: HeaderStyle(
        formatButtonVisible: false,
        titleCentered: true,
        titleTextStyle: Theme.of(context).textTheme.titleLarge!.copyWith(
          fontWeight: FontWeight.bold,
        ),
        leftChevronIcon: Icon(
          Icons.chevron_left,
          color: Theme.of(context).colorScheme.primary,
        ),
        rightChevronIcon: Icon(
          Icons.chevron_right,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
      
      daysOfWeekStyle: DaysOfWeekStyle(
        weekdayStyle: TextStyle(
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
          fontWeight: FontWeight.w600,
        ),
        weekendStyle: TextStyle(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.8),
          fontWeight: FontWeight.w600,
        ),
      ),
      
      // Custom day builder to show mood colors
      calendarBuilders: CalendarBuilders(
        defaultBuilder: (context, day, focusedDay) {
          final moodColor = _getMoodColorForDay(day);
          return _buildDayCell(context, day, moodColor, false, false);
        },
        todayBuilder: (context, day, focusedDay) {
          final moodColor = _getMoodColorForDay(day);
          return _buildDayCell(context, day, moodColor, true, false);
        },
        selectedBuilder: (context, day, focusedDay) {
          final moodColor = _getMoodColorForDay(day);
          return _buildDayCell(context, day, moodColor, false, true);
        },
      ),
      
      onDaySelected: (selectedDay, focusedDay) {
        setState(() {
          _selectedDay = selectedDay;
          _focusedDay = focusedDay;
        });
        widget.onDaySelected?.call(selectedDay);
      },
      
      onPageChanged: (focusedDay) {
        _focusedDay = focusedDay;
      },
    );
  }

  Widget _buildDayCell(
    BuildContext context,
    DateTime day,
    Color? moodColor,
    bool isToday,
    bool isSelected,
  ) {
    return Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isSelected
            ? Theme.of(context).colorScheme.primary
            : (isToday
                ? Theme.of(context).colorScheme.primary.withOpacity(0.2)
                : null),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Day number
          Text(
            '${day.day}',
            style: TextStyle(
              color: isSelected
                  ? Colors.white
                  : Theme.of(context).colorScheme.onSurface,
              fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          
          // Mood color indicator
          if (moodColor != null)
            Positioned(
              bottom: 4,
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: moodColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: moodColor.withOpacity(0.5),
                      blurRadius: 4,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
