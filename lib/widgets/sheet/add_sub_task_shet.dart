import 'package:flutter/material.dart';

class AddSubtaskSheet extends StatefulWidget {
  const AddSubtaskSheet({super.key});

  @override
  _AddSubtaskSheetState createState() => _AddSubtaskSheetState();
}

class _AddSubtaskSheetState extends State<AddSubtaskSheet> {
  final _titleController = TextEditingController();
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;

  Color _color = Colors.blueAccent;
  Color tlColor = Colors.redAccent;
  Color bgColor = Colors.red.shade50;

   Future<void> _pickStartTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) setState(() => _startTime = picked);
  }

  Future<void> _pickEndTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) setState(() => _endTime = picked);
  }

  String _formatTime(TimeOfDay t) {
    final hour = t.hourOfPeriod == 0 ? 12 : t.hourOfPeriod;
    final period = t.period == DayPeriod.am ? 'am' : 'pm';
    return '${hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')} $period';
  }


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        top: 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
        
          children: [
            Text('Add New Subtask',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
        
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 20),
        
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _timePickerButton(
                  label: 'Start Time',
                  time: _startTime,
                  onPressed: _pickStartTime,
                ),
                _timePickerButton(
                  label: 'End Time',
                  time: _endTime,
                  onPressed: _pickEndTime,
                ),
              ],
            ),
            const SizedBox(height: 20),
        
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Color: ', style: TextStyle(fontWeight: FontWeight.bold)),
                Wrap(
                  spacing: 8,
                  children: [
                    Colors.redAccent,
                    Colors.blueAccent,
                    Colors.greenAccent,
                    Colors.purpleAccent,
                    Colors.yellowAccent[700]!,
                  ].map((c) {
                    return GestureDetector(
                      onTap: () => setState(() => _color = c),
                      child: CircleAvatar(
                        radius: 14,
                        backgroundColor: c,
                        child: _color == c
                            ? const Icon(Icons.check, color: Colors.white, size: 16)
                            : null,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
            const SizedBox(height: 30),
        
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                if (_titleController.text.isEmpty ||
                    _startTime == null ||
                    _endTime == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please fill all fields')),
                  );
                  return;
                }
        
                final formattedStart = _formatTime(_startTime!);
                final formattedEnd = _formatTime(_endTime!);
        
                final newSubtask = {
                  'title': _titleController.text.trim(),
                  'startTime': formattedStart,
                  'endTime': formattedEnd,
                  'slot': '$formattedStart - $formattedEnd',
                  'tlColor': _color,
                  'bgColor': _color.withOpacity(0.1),
                };
        
                Navigator.pop(context, newSubtask);
              },
              child: const Text('Add Task'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _timePickerButton({
    required String label,
    required TimeOfDay? time,
    required VoidCallback onPressed,
  }) {
    return Expanded(
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: Text(
          time == null ? label : _formatTime(time),
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black87),
        ),
      ),
    );
  }
}
