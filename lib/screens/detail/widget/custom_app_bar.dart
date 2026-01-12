
import 'package:flutter/material.dart';
import 'package:task_management_app/screens/detail/detailScreen.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    required this.widget,
    required this.context,
  });

  final Detailscreen widget;
  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    final task = widget.task;
    final int done = task.desc
        .where((subtask) => subtask['done'] == true)
        .length;
    final int left = task.desc.length - done;
    return SliverAppBar(
      expandedHeight: 90,
      backgroundColor: Colors.black,
      leading: IconButton(
        onPressed: () => Navigator.of(context).pop(),
        icon: Icon(Icons.arrow_back_ios, color: Colors.white),
        iconSize: 20,
      ),
      actions: [Icon(Icons.more_vert, size: 40)],
      flexibleSpace: FlexibleSpaceBar(
        title: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${widget.task.title ?? "untitled"} tasks',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'You have $left tasks for today',
              style: TextStyle(fontSize: 12, color: Colors.grey[700]),
            ),
          ],
        ),
      ),
    );
  }
}
