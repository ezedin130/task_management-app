import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:task_management_app/model/tasks.dart';
import 'package:task_management_app/screens/detail/detailScreen.dart';
import 'package:task_management_app/services/task_service.dart';
import 'package:task_management_app/widgets/sheet/add_task_sheet.dart';

class Tasks extends StatefulWidget {
  const Tasks({super.key});

  @override
  State<Tasks> createState() => _TasksState();
}

class _TasksState extends State<Tasks> {
  List<Task> taskList = [];
  final FirebaseService _firebaseService = FirebaseService();

  @override
  void initState() {
    super.initState();
    taskList = [Task(isLast: true)];
  }

  // void _addTask(Task newTask) {
  //   setState(() {
  //     taskList.insert(taskList.length - 1, newTask);
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final fontScale = screenWidth / 400;
    final cardPadding = screenWidth * 0.035;
    final iconSize = screenWidth * 0.08;
    final crossAxisCount = screenWidth > 600 ? 3 : 2;

    return StreamBuilder<List<Task>>(
      stream: _firebaseService.getTasks(),
      builder: (context, snapshot) {
        // 🔄 Loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // ❌ Error
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        // ✅ Always build list (even if empty)
        final taskList = snapshot.data!..add(Task(isLast: true));

        return GridView.builder(
          itemCount: taskList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: screenWidth < 380 ? 0.9 : 1,
          ),
          itemBuilder: (context, index) => taskList[index].isLast!
              ? _buildAddTask(fontScale)
              : _buildTask(
                  context,
                  taskList[index],
                  fontScale,
                  cardPadding,
                  iconSize,
                ),
        );
      },
    );
  }

  Widget _buildAddTask(double fontScale) {
    return GestureDetector(
      onTap: () async {
        final newTask = await showModalBottomSheet<Task>(
          context: context,
          isScrollControlled: true,
          builder: (_) => AddTaskSheet(),
        );
        if (newTask != null) {
          setState(() {
            taskList.insert(taskList.length - 1, newTask);
          });
          await _firebaseService.addTask(newTask);
        }
      },
      child: DottedBorder(
        options: RectDottedBorderOptions(
          dashPattern: [10, 10],
          color: Colors.grey,
          strokeWidth: 2,
        ),

        child: Center(
          child: Text(
            '+ Add',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  Widget _buildTask(
    BuildContext context,
    Task task,
    double fontScale,
    double cardPadding,
    double iconSize,
  ) {
    final title = task.title ?? 'Untitled';
    final bgColor = task.bgColor ?? Colors.grey.shade200;
    final iconColor = task.iconColor ?? Colors.grey;
    final btnColor = task.btnColor ?? Colors.grey.shade300;
    final int done = task.desc
        .where((subtask) => subtask['done'] == true)
        .length;
    final int left = task.desc.length - done;
    return GestureDetector(
      onTap: () {
        if (task.isLast == true) return;
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (context) => Detailscreen(task)))
            .then((_) => setState(() {}));
      },
      child: Container(
        padding: EdgeInsets.all(cardPadding),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              task.iconData ?? Icons.help_outline,
              color: iconColor,
              size: iconSize,
            ),
            SizedBox(height: 20 * fontScale),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 18 * fontScale,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 15 * fontScale),
            Wrap(
              spacing: 5,
              runSpacing: 5,
              children: [
                _buildTaskStatus(btnColor, iconColor, '$left Left', fontScale),
                _buildTaskStatus(
                  Colors.white,
                  iconColor,
                  '$done Done',
                  fontScale,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskStatus(
    Color bgColor,
    Color textColor,
    String text,
    double fontScale,
  ) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 12 * fontScale,
        vertical: 8 * fontScale,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(color: textColor, fontSize: 12 * fontScale),
      ),
    );
  }
}
