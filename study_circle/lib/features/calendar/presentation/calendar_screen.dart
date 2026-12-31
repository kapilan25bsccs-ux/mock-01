import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../circles/presentation/circles_provider.dart';
import '../../profile/presentation/profile_provider.dart';
import 'calendar_provider.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  DateTime _selectedDate = DateTime.now();

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  void _showScheduleSheet(BuildContext context) {
    final circles =
        ref.read(studyCirclesProvider).map((c) => c.name).toList();
    final hostName = ref.read(profileProvider).name;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _ScheduleSessionSheet(
        initialDate: _selectedDate,
        circles: circles,
        onSchedule: (title, circleName, dateTime) {
          ref.read(calendarProvider.notifier).scheduleSession(
                title: title,
                circleName: circleName,
                dateTime: dateTime,
                hostName: hostName,
              );
          setState(() => _selectedDate = dateTime);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allSessions = ref.watch(calendarProvider);
    final daySessions = allSessions
        .where((s) => _isSameDay(s.dateTime, _selectedDate))
        .toList();
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Group-Session Calendar'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/'),
        ),
      ),
      body: Column(
        children: [
          CalendarDatePicker(
            initialDate: _selectedDate,
            firstDate: DateTime(2024),
            lastDate: DateTime(2030),
            onDateChanged: (date) => setState(() => _selectedDate = date),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppConstants.defaultPadding,
              12,
              AppConstants.defaultPadding,
              4,
            ),
            child: Row(
              children: [
                Text(
                  'Sessions on ${DateFormat.MMMd().format(_selectedDate)}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: daySessions.isEmpty
                ? Center(
                    child: Text(
                      'No group sessions scheduled for this date.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(AppConstants.defaultPadding),
                    itemCount: daySessions.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final session = daySessions[index];
                      final timeStr = DateFormat.jm().format(session.dateTime);
                      return Card(
                        child: ListTile(
                          leading: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              Icons.video_call_outlined,
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                          title: Text(
                            session.title,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            '${session.circleName}\n$timeStr • Host: ${session.hostName}',
                          ),
                          trailing: IconButton(
                            icon: Icon(
                              session.hasReminder
                                  ? Icons.notifications_active_rounded
                                  : Icons.notifications_none_rounded,
                              color: session.hasReminder
                                  ? colorScheme.primary
                                  : null,
                            ),
                            tooltip: session.hasReminder
                                ? 'Reminder on'
                                : 'Set reminder',
                            onPressed: () {
                              ref
                                  .read(calendarProvider.notifier)
                                  .toggleReminder(session.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    session.hasReminder
                                        ? 'Reminder removed for ${session.title}'
                                        : 'Reminder set for ${session.title}',
                                  ),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showScheduleSheet(context),
        icon: const Icon(Icons.event_available_outlined),
        label: const Text('Schedule Session'),
      ),
    );
  }
}

class _ScheduleSessionSheet extends StatefulWidget {
  const _ScheduleSessionSheet({
    required this.initialDate,
    required this.circles,
    required this.onSchedule,
  });

  final DateTime initialDate;
  final List<String> circles;
  final void Function(String title, String circleName, DateTime dateTime)
      onSchedule;

  @override
  State<_ScheduleSessionSheet> createState() => _ScheduleSessionSheetState();
}

class _ScheduleSessionSheetState extends State<_ScheduleSessionSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  late DateTime _pickedDate;
  TimeOfDay _pickedTime = const TimeOfDay(hour: 18, minute: 0);
  late String _selectedCircle;

  @override
  void initState() {
    super.initState();
    _pickedDate = widget.initialDate;
    _selectedCircle =
        widget.circles.isNotEmpty ? widget.circles.first : 'Study Circle';
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final result = await showDatePicker(
      context: context,
      initialDate: _pickedDate,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (result != null) {
      setState(() => _pickedDate = result);
    }
  }

  Future<void> _pickTime() async {
    final result = await showTimePicker(
      context: context,
      initialTime: _pickedTime,
    );
    if (result != null) {
      setState(() => _pickedTime = result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + bottomInset),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Schedule Group Session',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Session Topic',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().length < 3)
                    ? 'Enter a session topic'
                    : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _selectedCircle,
                decoration: const InputDecoration(
                  labelText: 'Study Circle',
                  border: OutlineInputBorder(),
                ),
                items: widget.circles
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedCircle = value);
                  }
                },
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pickDate,
                      icon: const Icon(Icons.calendar_today_outlined),
                      label: Text(DateFormat.yMMMd().format(_pickedDate)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _pickTime,
                      icon: const Icon(Icons.access_time_outlined),
                      label: Text(_pickedTime.format(context)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () {
                  if (!_formKey.currentState!.validate()) return;
                  final combined = DateTime(
                    _pickedDate.year,
                    _pickedDate.month,
                    _pickedDate.day,
                    _pickedTime.hour,
                    _pickedTime.minute,
                  );
                  widget.onSchedule(
                    _titleController.text,
                    _selectedCircle,
                    combined,
                  );
                  Navigator.of(context).pop();
                },
                child: const Text('Schedule Session'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
