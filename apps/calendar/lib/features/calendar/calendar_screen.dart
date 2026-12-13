import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

enum CalendarViewMode { month, week, day, agenda }

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key, this.initialMode = CalendarViewMode.month});

  final CalendarViewMode initialMode;

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late CalendarViewMode _mode = widget.initialMode;
  DateTime _focusedDate = DateTime.now();

  void _stepDate(int delta) {
    setState(() {
      _focusedDate = switch (_mode) {
        CalendarViewMode.month => DateTime(_focusedDate.year, _focusedDate.month + delta, 1),
        CalendarViewMode.week => _focusedDate.add(Duration(days: 7 * delta)),
        CalendarViewMode.day || CalendarViewMode.agenda => _focusedDate.add(Duration(days: delta)),
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    final headerText = DateFormat.yMMMM().format(_focusedDate);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              IconButton(icon: const Icon(Icons.chevron_left), onPressed: () => _stepDate(-1)),
              Expanded(
                child: Text(headerText, style: Theme.of(context).textTheme.titleMedium),
              ),
              TextButton(
                onPressed: () => setState(() => _focusedDate = DateTime.now()),
                child: const Text('Today'),
              ),
              IconButton(icon: const Icon(Icons.chevron_right), onPressed: () => _stepDate(1)),
            ],
          ),
        ),
        SegmentedButton<CalendarViewMode>(
          segments: const [
            ButtonSegment(value: CalendarViewMode.month, label: Text('Month')),
            ButtonSegment(value: CalendarViewMode.week, label: Text('Week')),
            ButtonSegment(value: CalendarViewMode.day, label: Text('Day')),
            ButtonSegment(value: CalendarViewMode.agenda, label: Text('Agenda')),
          ],
          selected: {_mode},
          onSelectionChanged: (s) => setState(() => _mode = s.first),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: Center(
            child: Text(
              '${_mode.name.toUpperCase()} VIEW — ${DateFormat.yMMMd().format(_focusedDate)}',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
      ],
    );
  }
}
