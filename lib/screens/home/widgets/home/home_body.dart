import 'package:flutter/material.dart';
import 'package:task_management_app/widgets/payment/buy_me_coffee.dart';
import 'package:task_management_app/widgets/tasks/tasks.dart';

class HomeBody extends StatelessWidget {
  const HomeBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GoPremiem(),
        Container(
          padding: EdgeInsets.all(15),
          child: Text(
            'Tasks',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(child: Tasks()),
      ],
    );
  }
}