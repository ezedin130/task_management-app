
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:task_management_app/screens/home/widgets/account/logout_section.dart';
import 'package:task_management_app/screens/home/widgets/account/profile_section.dart';
import 'package:task_management_app/widgets/payment/buy_me_coffee.dart';

class AccountBody extends StatelessWidget {
  const AccountBody({
    super.key,
    required this.user,
    required this.context,
  });

  final User user;
  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: 20),
          ProfileSection(user: user),
          SizedBox(height: 20),
          GoPremiem(),
          SizedBox(height: 20),
          LogoutSection(context: context),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}