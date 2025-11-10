import 'package:candidate_management_frontend/src/core/widgets/page_empty_data_widget.dart';
import 'package:flutter/material.dart';
import 'package:forui/forui.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Text(
          //   'Interview Schedule',
          //   style: Theme.of(context).textTheme.headlineMedium,
          // ),
          // const SizedBox(height: 16),
          FLineCalendar(
            // initialSelection: DateTime.now().subtract(const Duration(days: 1)),
            initialSelection: DateTime.now(),
          ),
          PageEmptyDataWidget(
            title: 'No scheduled interviews',
            message:
                'You have no interviews scheduled. Scheduled interviews will appear here.',
            icon: Icons.schedule,
          ),
        ],
      ),
    );
  }
}
