import 'package:flutter/material.dart';

class DateTimeField extends StatefulWidget {
  final String label;
  final ValueChanged<DateTime>? onChanged;
  final TextEditingController controller;

  const DateTimeField({super.key, this.label = 'Date and time', this.onChanged, required this.controller});

  @override
  State<DateTimeField> createState() => _DateTimeFieldState();
}

class _DateTimeFieldState extends State<DateTimeField> {
  DateTime? value;

  String formatGoTime(DateTime dt, {String? zoneName}) {
    return dt.toUtc().toIso8601String();
  }

  Future<void> _pick() async {
    final now = DateTime.now();

    final date = await showDatePicker(
      context: context,
      initialDate: value ?? now,
      firstDate: DateTime.now(),
      lastDate: DateTime(now.year + 5),

      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: Theme.of(context).colorScheme.primary, 
              onPrimary: Theme.of(context).colorScheme.secondary,  
              onSurface: Theme.of(context).colorScheme.tertiary,   
            ),
            datePickerTheme: DatePickerThemeData(
              backgroundColor: Theme.of(context).colorScheme.surface,
              headerForegroundColor: Theme.of(context).colorScheme.tertiary,
              headerHeadlineStyle: Theme.of(context).textTheme.headlineLarge!.copyWith(fontSize: 25)
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.tertiary),
            ),
          ),
          child: child!,
        );
      },
    );
    if (date == null || !mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(value ?? now),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: Theme.of(context).colorScheme.primary, 
              onPrimary: Theme.of(context).colorScheme.secondary,  
              onSurface: Theme.of(context).colorScheme.tertiary,   
            ),
            timePickerTheme: TimePickerThemeData(
              backgroundColor: Theme.of(context).colorScheme.surface,

              hourMinuteColor: Theme.of(context).colorScheme.primary,
              hourMinuteTextColor: Theme.of(context).colorScheme.tertiary,
              
              dayPeriodColor: Theme.of(context).colorScheme.primary,
              dayPeriodTextColor: Theme.of(context).colorScheme.tertiary,

              dialBackgroundColor: Theme.of(context).colorScheme.primary,
              dialHandColor: Theme.of(context).colorScheme.secondary,
              dialTextColor: Theme.of(context).colorScheme.tertiary,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.tertiary),
            ),
          ),
          child: child!,
        );
      },
    );
    if (time == null) return;

    final picked = DateTime(date.year, date.month, date.day, time.hour, time.minute);

    setState(() {
      value = picked;
      widget.controller.text = formatGoTime(picked);
    });
    widget.onChanged?.call(picked);
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      readOnly: true,
      onTap: _pick,
      decoration: InputDecoration(
        suffixIcon: Icon(
          Icons.calendar_month,
          color: Theme.of(context).colorScheme.primary
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 1
          )
        ),
        labelText: '${ widget.label }:'
      ),
    );
  }
}