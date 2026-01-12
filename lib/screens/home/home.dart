import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:task_management_app/screens/chat_bot/chat_bot_page.dart';
import 'package:task_management_app/screens/home/widgets/account/account_body.dart';
import 'package:task_management_app/screens/home/widgets/appbar/custom_account_app_bar.dart';
import 'package:task_management_app/screens/home/widgets/appbar/custom_home_app_bar.dart';
import 'package:task_management_app/screens/home/widgets/home/home_body.dart';
import 'package:task_management_app/screens/home/widgets/navbar/custom_nav_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final user = FirebaseAuth.instance.currentUser!;
  int _selectedIndex = 0;
  bool isDarkMode = false;
  bool notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _selectedIndex == 0
          ? CustomHomeAppBar(user: user)
          : CustomAccountAppBar(),
      body: _selectedIndex == 0
          ? HomeBody()
          : AccountBody(user: user, context: context),
      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index; // switch AppBar and body
          });
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 0,
              backgroundColor: Colors.black,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ChatBotPage()),
                );
              },
              child: Icon(Icons.smart_toy_outlined, size: 35),
            )
          : null,
    );
  }
}
