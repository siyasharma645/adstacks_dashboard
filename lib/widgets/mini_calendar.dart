import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import '../theme/app_theme.dart';

class MiniCalendar extends StatefulWidget {
  const MiniCalendar({super.key});

  @override
  State<MiniCalendar> createState() => _MiniCalendarState();
}

class _MiniCalendarState extends State<MiniCalendar> {
  DateTime focusedDay = DateTime.now();
  DateTime? selectedDay;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(AppRadii.card),
        border: Border.all(color: AppColors.borderGrey),
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text('GENERAL 10:00 AM TO 7:00 PM',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.textGrey)),
          ),
          const SizedBox(height: 8),
          TableCalendar(
            firstDay: DateTime(2015, 1, 1),
            lastDay: DateTime(2035, 12, 31),
            focusedDay: focusedDay,
            selectedDayPredicate: (day) => isSameDay(selectedDay, day),
            onDaySelected: (sel, foc) => setState(() {
              selectedDay = sel;
              focusedDay = foc;
            }),
            headerStyle: HeaderStyle(
              formatButtonVisible: false,
              titleCentered: false,
              titleTextStyle: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textDark),
              leftChevronVisible: false,
              rightChevronVisible: false,
            ),
            daysOfWeekStyle: DaysOfWeekStyle(
              weekdayStyle: TextStyle(fontSize: 10, color: AppColors.textGrey),
              weekendStyle: TextStyle(fontSize: 10, color: AppColors.textGrey),
            ),
            calendarStyle: CalendarStyle(
              outsideDaysVisible: true,
              defaultTextStyle: TextStyle(fontSize: 11, color: AppColors.textDark),
              weekendTextStyle: TextStyle(fontSize: 11, color: AppColors.textDark),
              outsideTextStyle: TextStyle(fontSize: 11, color: AppColors.textGrey),
              todayDecoration: BoxDecoration(
                color: AppColors.primaryPurple.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              todayTextStyle: const TextStyle(color: AppColors.primaryPurple, fontWeight: FontWeight.w700),
              selectedDecoration: const BoxDecoration(
                color: AppColors.primaryPurple,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}