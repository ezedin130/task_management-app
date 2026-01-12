import 'package:flutter/material.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_stripe/flutter_stripe.dart';

import 'package:task_management_app/firebase_options.dart';
import 'package:task_management_app/util/auth_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //pk_test_51SKH8gIgGg35yfjagv928Ji7VAvfScwQigIx27XN6nTXLai8J1ru5zr2hfW6c6Ndych7r0afMIfZPTz9DsdFqf0y00vT7H600Q
  //merchant.com.example
  Stripe.publishableKey = 'YOUR_PUBLISHABLE_KEY';
  Stripe.merchantIdentifier = 'YOUR_MERCHANT_IDENTIFIER';
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task Manager',
      home: AuthPage(),
    );
  }
}
