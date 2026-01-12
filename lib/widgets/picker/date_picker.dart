import 'package:flutter/material.dart';
import 'package:date_picker_timeline/date_picker_timeline.dart' as timeline;

class DatePicker extends StatefulWidget {
  const DatePicker({super.key});

  @override
  State<DatePicker> createState() => _DatePickerState();
}

class _DatePickerState extends State<DatePicker> {
  DateTime _selectedDate = DateTime.now();
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        timeline.DatePicker(
          DateTime.now().subtract(
            const Duration(days: 2),
          ),
          initialSelectedDate: _selectedDate,
          selectionColor: Colors.blue,
          selectedTextColor: Colors.white,
          daysCount: 14,
          height: 90,
          dateTextStyle: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          dayTextStyle: const TextStyle(fontSize: 12, color: Colors.grey),
          monthTextStyle: const TextStyle(fontSize: 10, color: Colors.grey),
          onDateChange: (date) {
            setState(() {
              _selectedDate = date;
            });
          },
        ),
      ],
    );
  }
}
