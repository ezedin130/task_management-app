import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LogoutSection extends StatelessWidget {
  const LogoutSection({
    super.key,
    required this.context,
  });

  final BuildContext context;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Icon(Icons.logout),
          title: Text('Logout'),
          trailing: Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () async {
            await FirebaseAuth.instance.signOut();
            Navigator.of(context).pushReplacementNamed('/login');
          },
        ),
      ],
    );
  }
}