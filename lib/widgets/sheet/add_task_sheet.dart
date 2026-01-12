import 'package:flutter/material.dart';
import 'package:task_management_app/model/tasks.dart';
class AddTaskSheet extends StatefulWidget {
  const AddTaskSheet({super.key});

  @override
  _AddTaskSheetState createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<AddTaskSheet> {
  final _titleController = TextEditingController();
  Color selectedColor = Colors.orange.shade100;
  IconData selectedIcon = Icons.person;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Create New Task', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          TextField(
            controller: _titleController,
            decoration: InputDecoration(labelText: 'Title'),
          ),
          SizedBox(height: 10),
          Wrap(
            spacing: 10,
            children: [
              _colorOption(Colors.orange.shade100),
              _colorOption(Colors.green.shade100),
              _colorOption(Colors.blue.shade100),
              _colorOption(Colors.purple.shade100),
            ],
          ),
          SizedBox(height: 10),
          Wrap(
            spacing: 10,
            children: [
              _iconOption(Icons.person),
              _iconOption(Icons.cases_rounded),
              _iconOption(Icons.favorite),
              _iconOption(Icons.book),
            ],
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (_titleController.text.isNotEmpty) {
                Navigator.pop(
                  context,
                  Task(
                    title: _titleController.text,
                    iconData: selectedIcon,
                    bgColor: selectedColor,
                    iconColor: Colors.black,
                    btnColor: selectedColor.withOpacity(0.7),
                    left: 0,
                    done: 0,
                    desc: [],
                  ),
                );
              }
            },
            child: Text('Add Task'),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _colorOption(Color color) => GestureDetector(
        onTap: () => setState(() => selectedColor = color),
        child: CircleAvatar(
          backgroundColor: color,
          child: selectedColor == color ? Icon(Icons.check, color: Colors.black) : null,
        ),
      );

  Widget _iconOption(IconData icon) => GestureDetector(
        onTap: () => setState(() => selectedIcon = icon),
        child: CircleAvatar(
          backgroundColor: Colors.grey.shade200,
          child: Icon(icon, color: selectedIcon == icon ? Colors.blue : Colors.black),
        ),
      );
}
