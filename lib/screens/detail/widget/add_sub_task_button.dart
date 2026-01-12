
import 'package:flutter/material.dart';
import 'package:task_management_app/widgets/sheet/add_sub_task_shet.dart';

class AddSubtaskButton extends StatelessWidget {
  final Future<void> Function(Map<String, dynamic> newSubtask) onAddSubtask;

  const AddSubtaskButton({super.key, required this.onAddSubtask});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final newSubtask = await showModalBottomSheet<Map<String, dynamic>>(
          context: context,
          isScrollControlled: true,
          builder: (_) => FractionallySizedBox(
            heightFactor: 0.5,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: const AddSubtaskSheet(),
            ),
          ),
        );

        if (newSubtask != null) {
          await onAddSubtask(newSubtask);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        margin: const EdgeInsets.only(bottom: 25),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.add, size: 18),
            SizedBox(width: 5),
            Text(
              'Add Task',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
