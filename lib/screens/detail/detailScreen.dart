import 'package:flutter/material.dart';
import 'package:task_management_app/model/tasks.dart';
import 'package:task_management_app/screens/detail/widget/add_sub_task_button.dart';
import 'package:task_management_app/screens/detail/widget/custom_app_bar.dart';
import 'package:task_management_app/widgets/picker/date_picker.dart';
import 'package:task_management_app/widgets/tasks/task_tile.dart';
import 'package:task_management_app/widgets/tasks/task_timeline.dart';
import 'package:task_management_app/services/task_service.dart';

class Detailscreen extends StatefulWidget {
  final Task task;
  const Detailscreen(this.task, {super.key});

  @override
  State<Detailscreen> createState() => _DetailscreenState();
}

class _DetailscreenState extends State<Detailscreen> {
  List<Map<String, dynamic>> detailList = [];
  List<Task> taskList = [];
  @override
  void initState() {
    super.initState();
    detailList = List<Map<String, dynamic>>.from(widget.task.desc);
  }

  Future<void> _addSubtask(Map<String, dynamic> newSubtask) async {
    setState(() {
      detailList.add(newSubtask);
      widget.task.desc = detailList;
    });
    final taskId = widget.task.id;
    if (taskId != null) {
      try {
        await FirebaseService().updateTask(taskId, detailList);
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Failed to save subtask: $e')));
        }
      }
    }
  }

  Future<void> _toggleSubtaskDone(int index) async {
    setState(() {
      detailList[index]['done'] = !(detailList[index]['done'] ?? false);
      widget.task.desc = detailList;
    });
    final taskId = widget.task.id;
    if (taskId != null) {
      try {
        await FirebaseService().updateTask(taskId, detailList);
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to update subtask: $e')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              CustomAppBar(widget: widget, context: context),
              SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [DatePicker(), TaskTile()],
                  ),
                ),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate((_, index) {
                  return TaskTimeline(
                    detailList[index],
                    onToggleDone: () => _toggleSubtaskDone(index),
                  );
                }, childCount: detailList.length),
              ),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: AddSubtaskButton(
              onAddSubtask: _addSubtask,
            ),
          ),
        ],
      ),
    );
  }
}
